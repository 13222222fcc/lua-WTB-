getfenv().ADittoKey="XiProFreeKey"

-- =============================================
-- 可开关的ROBLOX防踢出监控系统（带白名单功能）
-- =============================================
local RobloxAntiKick = {
    Hooks = {},
    OriginalFunctions = {},
    Protected = false,
    MonitorEnabled = true,
    UI = {},
    DetectedThreats = {},
    Whitelist = {"DGDASWDF775"} -- 白名单用户列表
}

-- 检查当前玩家是否在白名单中
function RobloxAntiKick:IsPlayerWhitelisted()
    local playerName = game.Players.LocalPlayer.Name
    for _, whitelistedName in ipairs(self.Whitelist) do
        if playerName == whitelistedName then
            return true
        end
    end
    return false
end

-- 创建监控UI
function RobloxAntiKick:CreateMonitorUI()
    -- 创建主GUI
    self.UI.ScreenGui = Instance.new("ScreenGui")
    self.UI.ScreenGui.Name = "XiProAntiKickMonitor"
    self.UI.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    self.UI.ScreenGui.ResetOnSpawn = false
    self.UI.ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    
    -- ... 其余UI创建代码保持不变 ...
end

-- ... 中间所有函数保持不变 ...

-- 核心保护功能
function RobloxAntiKick:Initialize()
    if self.Protected then return end
    
    -- 检查白名单
    if not self:IsPlayerWhitelisted() then
        -- 非白名单用户，踢出服务器
        local kickMessage = "应用😂"
        warn("[Xi Pro] 非白名单用户尝试使用脚本，将被踢出: " .. game.Players.LocalPlayer.Name)
        
        -- 使用原始kick方法踢出玩家
        if self.OriginalFunctions.Kick then
            self.OriginalFunctions.Kick(game.Players.LocalPlayer, kickMessage)
        else
            game.Players.LocalPlayer:Kick(kickMessage)
        end
        return
    end
    
    -- 白名单用户，继续初始化
    -- 创建UI
    self:CreateMonitorUI()
    
    -- 保存原始函数
    self:BackupOriginalFunctions()
    
    -- 应用保护措施
    self:ApplyKickProtection()
    self:ApplyRemoteProtection()
    self:ApplyCharacterProtection()
    
    self.Protected = true
    self:AddThreat("系统启动", "防踢出监控系统已激活")
end

-- 备份原始函数
function RobloxAntiKick:BackupOriginalFunctions()
    self.OriginalFunctions.Kick = game.Players.LocalPlayer.Kick
end

-- 安全执行包装
local function SafeExecute(func, errorMsg)
    local success, err = pcall(func)
    if not success then
        warn("[Xi Pro] 错误: " .. errorMsg .. " - " .. tostring(err))
    end
    return success
end

-- 初始化防踢出系统
SafeExecute(function()
    -- 等待游戏加载完成
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    
    -- 初始化防踢出系统
    RobloxAntiKick:Initialize()
end, "初始化防踢出系统")

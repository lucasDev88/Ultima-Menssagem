local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ModulesFolder = ReplicatedStorage:WaitForChild("Modules")

local LoadedModules = {}

for _, module in ipairs(ModulesFolder:GetChildren()) do
    if module:IsA("ModuleScript") then
        local sucess, result = pcall(require, module)
        if sucess and type(result) == "table" then
            if result.Init then
                result:Init()
            end
            LoadedModules[module.Name] = result
        else
            warn("Erro ao carregar o módulo:", module.Name)
        end
    end
end

print("Client modules carregados")
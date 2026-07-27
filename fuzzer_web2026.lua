local URL_ALVO = "ALVO"

local wordlist = {"admin", "config", "login", "backup", "teste", "upload"}
print("Testando caminhos...\n")

for i, palavra in ipairs(wordlist) do
  local link_final = URL_ALVO .. palavra
  
  
  local sucesso, tipo_retorno, codigo = os.execute("wget --spider -q i" .. link_final)
  
  if sucesso == true or codigo == 0 then
    print("Encontrado: " .. link_final)
  else
    print("Nao existe: " .. link_final)
  end
end

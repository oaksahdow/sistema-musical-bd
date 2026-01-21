# Modelo Entidade-Relacionamento - Sistema Musical

## 1. ENTIDADES PRINCIPAIS

### GRAVADORA
```sql
GRAVADORA (
    Codigo_Gravadora INT PRIMARY KEY,
    Nome_Gravadora VARCHAR(100),
    Endereco VARCHAR(200),
    Telefone VARCHAR(20),
    Contato VARCHAR(100),
    URL VARCHAR(255)
)

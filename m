From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python_module/fastapi does not expose the CLI program
Date: Sun, 07 Jul 2024 17:19:55 +0000
Message-ID: <311161.c2212514447@nixpkgs.nixlore.dev>
In-Reply-To: <311161@nixpkgs.nixlore.dev>
References: <311161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311161#issuecomment-2212514447
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum?

```
❯ nix shell nixpkgs#python3Packages.fastapi
❯ fastapi
fish: Unknown command: fastapi
❯ nix shell nixpkgs#fastapi-cli
❯ fastapi --help
                                                                                                                                                                                                                                                                             
 Usage: fastapi [OPTIONS] COMMAND [ARGS]...                                                                                                                                                                                                                                  
                                                                                                                                                                                                                                                                             
 FastAPI CLI - The fastapi command line app. 😎                                                                                                                                                                                                                              
 Manage your FastAPI projects, run your FastAPI apps, and more.                                                                                                                                                                                                              
                                                                                                                                                                                                                                                                             
 Read more in the docs: https://fastapi.tiangolo.com/fastapi-cli/.                                                                                                                                                                                                           
                                                                                                                                                                                                                                                                             
╭─ Options ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ --version                                                    Show the version and exit.                                                                                                                                                                                   │
│ --install-completion        [bash|zsh|fish|powershell|pwsh]  Install completion for the specified shell. [default: None]                                                                                                                                                  │
│ --show-completion           [bash|zsh|fish|powershell|pwsh]  Show completion for the specified shell, to copy it or customize the installation. [default: None]                                                                                                           │
│ --help                                                       Show this message and exit.                                                                                                                                                                                  │
╰───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
╭─ Commands ────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ dev   Run a FastAPI app in development mode. 🧪                                                                                                                                                                                                                           │
│ run   Run a FastAPI app in production mode. 🚀                                                                                                                                                                                                                            │
╰───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯

❯         
```

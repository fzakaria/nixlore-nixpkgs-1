From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ollama: init at 0.8.1
Date: Sat, 09 Nov 2024 14:55:20 +0000
Message-ID: <344746.c2466247455@nixpkgs.nixlore.dev>
In-Reply-To: <344746@nixpkgs.nixlore.dev>
References: <344746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344746#issuecomment-2466247455
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've upgraded the package to the latest version (0.7.0) and verified the new functionality is present:
```
[nix-shell:~/Code/Nix/nixpkgs]$ llm plugins
[
  {
    "name": "llm-ollama",
    "hooks": [
      "register_commands",
      "register_embedding_models",
      "register_models"
    ],
    "version": "0.7.0"
  }
]
```

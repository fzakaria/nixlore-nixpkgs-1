From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llm-ollama: move to pythonPackages as it is not an application
Date: Wed, 08 Jan 2025 15:56:21 +0000
Message-ID: <372171.r2537547926@nixpkgs.nixlore.dev>
In-Reply-To: <372171@nixpkgs.nixlore.dev>
References: <372171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372171#pullrequestreview-2537547926
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on NixOS and seems to build and work as expected:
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
    "version": "0.8.1"
  }       
]
```

Thank you and sorry for not realizing about this sooner.

Reviewed-by: Erethon <Erethon@users.noreply.github.com>

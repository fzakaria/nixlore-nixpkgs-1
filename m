From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Wed, 25 Sep 2024 02:18:42 +0000
Message-ID: <343184.c2372752186@nixpkgs.nixlore.dev>
In-Reply-To: <343184@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#issuecomment-2372752186
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ProjectInitiative All build fails because of the wrong cargo vendor hash according to ofborg.

@Bot-wxt1221 Lastest changes I just pushed show the following working for me locally.
```
nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
nix-build -A lsp-ai.src --check
nix-build -A lsp-ai
```

If you have any additional checks I can run against, please let me know so I don't waste more reviewing time :)


Furthermore, I see ofborg passthrough failed on darwin. I don't have a mac to test with, so not sure how to solve that problem.

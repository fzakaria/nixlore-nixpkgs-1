From: "petertriho" <petertriho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Sat, 06 Jul 2024 12:29:42 +0000
Message-ID: <320463.c2211756445@nixpkgs.nixlore.dev>
In-Reply-To: <320463@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#issuecomment-2211756445
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leana8959 I'm not sure if there's a nix way of fixing the issue. But I just moved the log file to another location e.g.
```
lspconfig["fish_lsp"].setup({
        cmd_env = {
            fish_lsp_show_client_popups = false,
            fish_lsp_logfile = "/tmp/fish_lsp_logs.txt",
        },
    })
```

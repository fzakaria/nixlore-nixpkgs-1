From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-terminal-exec: init module
Date: Thu, 11 Apr 2024 13:47:58 +0000
Message-ID: <303225.rc1561054199@nixpkgs.nixlore.dev>
In-Reply-To: <303225.patch.04a7f3c37157@nixpkgs.nixlore.dev>
References: <303225@nixpkgs.nixlore.dev> <303225.patch.04a7f3c37157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303225#discussion_r1561054199
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/terminal-exec.nix b/nixos/modules/config/xdg/terminal-exec.nix
> @@ -0,0 +1,64 @@
> [...]
> +}:
> +
> +let
> +  cfg = config.xdg.terminal-exec;
> +in
> +with lib;
> +{
> +  meta.maintainers = with maintainers; [ Cryolitia ];

```suggestion
  meta.maintainers = with lib.maintainers; [ Cryolitia ];
```

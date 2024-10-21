From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.tun2socks: init module
Date: Mon, 21 Oct 2024 14:46:26 +0000
Message-ID: <348055.rc1808970799@nixpkgs.nixlore.dev>
In-Reply-To: <348055.patch.7a44ed332ece@nixpkgs.nixlore.dev>
References: <348055@nixpkgs.nixlore.dev> <348055.patch.7a44ed332ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348055#discussion_r1808970799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tun2socks.nix b/nixos/modules/services/networking/tun2socks.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.services.tun2socks;
> +  settingsFormat = pkgs.formats.yaml { };
> +in
> +with lib;

```suggestion
```
we don't do that anymore

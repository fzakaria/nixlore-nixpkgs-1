From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.fireworks-ai: 0.15.13 -> 0.17.16
Date: Sun, 15 Jun 2025 01:58:09 +0000
Message-ID: <416762.rc2147400039@nixpkgs.nixlore.dev>
In-Reply-To: <416762.patch.c9be4e509ea3@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev> <416762.patch.c9be4e509ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762#discussion_r2147400039
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
> @@ -25,29 +36,98 @@
>    tqdm,
>  }:
>  
> +let
> +  asyncstdlib-fw = buildPythonPackage rec {
> +    pname = "asyncstdlib_fw";

```suggestion
    pname = "asyncstdlib-fw";
```

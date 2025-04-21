From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollama: 1.28.5 -> 1.33.0
Date: Mon, 21 Apr 2025 19:54:25 +0000
Message-ID: <400439.rc2052922976@nixpkgs.nixlore.dev>
In-Reply-To: <400439.patch.dd75e3fb9c59@nixpkgs.nixlore.dev>
References: <400439@nixpkgs.nixlore.dev> <400439.patch.dd75e3fb9c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400439#discussion_r2052922976
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
> @@ -2,42 +2,31 @@
> [...]
> -  versionCheckHook,
> +  nix-update-script,
>  }:
>  
>  buildGoModule rec {
>    pname = "gollama";
> -  version = "1.28.5";
> +  version = "v1.33.0";

```suggestion
  version = "1.33.0";
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: 0.9.34 -> 0.9.36
Date: Mon, 21 Apr 2025 18:34:57 +0000
Message-ID: <399667.rc2052835879@nixpkgs.nixlore.dev>
In-Reply-To: <399667.patch.f3c2c61fb380@nixpkgs.nixlore.dev>
References: <399667@nixpkgs.nixlore.dev> <399667.patch.f3c2c61fb380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399667#discussion_r2052835879
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
> @@ -17,17 +17,18 @@
> [...]
>    vmtouch,
> +  gitUpdater,
>  }:
>  
>  mkDerivationWith python3Packages.buildPythonApplication rec {
>    pname = "rapid-photo-downloader";
> -  version = "0.9.34";
> +  version = "0.9.36";

```suggestion
  pyproject = true;

```

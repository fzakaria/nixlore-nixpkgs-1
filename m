From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpclient: decouples from gpauth
Date: Mon, 10 Feb 2025 20:42:53 +0000
Message-ID: <380850.rc1949857450@nixpkgs.nixlore.dev>
In-Reply-To: <380850.patch.23049888e5fe@nixpkgs.nixlore.dev>
References: <380850@nixpkgs.nixlore.dev> <380850.patch.23049888e5fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380850#discussion_r1949857450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
> @@ -8,12 +8,21 @@
> [...]
>  }:
>  
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage rec {
>    pname = "gpclient";
>  
> -  inherit (gpauth) version src meta;
> +  version = "2.4.1";

```suggestion
  version = "2.4.1";

```

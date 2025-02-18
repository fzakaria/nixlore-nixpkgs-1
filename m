From: "mtroberts" <mtroberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mokuro: 0.2.1 -> 0.2.2
Date: Tue, 18 Feb 2025 20:28:01 +0000
Message-ID: <380446.rc1960547644@nixpkgs.nixlore.dev>
In-Reply-To: <380446.rc1948119752@nixpkgs.nixlore.dev>
References: <380446@nixpkgs.nixlore.dev> <380446.rc1948119752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380446#discussion_r1960547644
X-GitHub-Login: mtroberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mokuro/package.nix b/pkgs/by-name/mo/mokuro/package.nix
> @@ -45,6 +43,7 @@ python3Packages.buildPythonApplication rec {
>    doCheck = false;
>  
>    meta = {
> +    changelog = "https://github.com/kha-white/mokuro/releases/tag/${src.tag}";

Appreciate your work on this.

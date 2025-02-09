From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mokuro: 0.2.1 -> 0.2.2
Date: Sun, 09 Feb 2025 14:27:32 +0000
Message-ID: <380446.rc1948119752@nixpkgs.nixlore.dev>
In-Reply-To: <380446.patch.01137327f6ca@nixpkgs.nixlore.dev>
References: <380446@nixpkgs.nixlore.dev> <380446.patch.01137327f6ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380446#discussion_r1948119752
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mokuro/package.nix b/pkgs/by-name/mo/mokuro/package.nix
> @@ -45,6 +43,7 @@ python3Packages.buildPythonApplication rec {
>    doCheck = false;
>  
>    meta = {
> +    changelog = "https://github.com/kha-white/mokuro/releases/tag/${src.tag}";

using `src.tag` breaks the override interface, please use `version` directly

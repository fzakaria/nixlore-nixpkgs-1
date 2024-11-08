From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litecli: 1.11.0 -> 1.12.3
Date: Fri, 08 Nov 2024 19:51:08 +0000
Message-ID: <354267.rc1834992360@nixpkgs.nixlore.dev>
In-Reply-To: <354267.patch.d2e1e70038a0@nixpkgs.nixlore.dev>
References: <354267@nixpkgs.nixlore.dev> <354267.patch.d2e1e70038a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354267#discussion_r1834992360
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litecli/package.nix b/pkgs/by-name/li/litecli/package.nix
> @@ -1,18 +1,21 @@
> [...]
>  python3Packages.buildPythonApplication rec {
>    pname = "litecli";
> -  version = "1.11.0";
> +  version = "1.12.3";
> +
> +  format = "pyproject";
>  
>    src = fetchPypi {

Use `fetchFromGitHub` if possible.

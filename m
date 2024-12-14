From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catbox: init at 0.2.2
Date: Sat, 14 Dec 2024 20:20:29 +0000
Message-ID: <364887.rc1885377794@nixpkgs.nixlore.dev>
In-Reply-To: <364887.rc1885104062@nixpkgs.nixlore.dev>
References: <364887@nixpkgs.nixlore.dev> <364887.rc1885104062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364887#discussion_r1885377794
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catbox/package.nix b/pkgs/by-name/ca/catbox/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildGoModule rec {
> +  pname = "catbox";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "konimarti";
> +    repo = "catbox";
> +    rev = "v${version}";

Thanks, `tag` was new to me!

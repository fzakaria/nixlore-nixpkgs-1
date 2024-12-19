From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 19 Dec 2024 09:36:38 +0000
Message-ID: <354137.rc1891446480@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.b6262e05e9cc@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.b6262e05e9cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1891446480
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "cocom";
> +  version = "0.996";
> +
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/cocom/git";
> +    sha256 = "sha256-utLafkznMC4LrZgF6vKehtIGMwNMwLP9M9Nwu/RyWio=";
> +    rev = "64ee80224aa13f9944d439f3f90862ca76158705";
> +  };

Why not the [release tarball](https://sourceforge.net/projects/cocom/files/cocom%20sources/cocom-0.996/)?

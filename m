From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webdav: 5.7.0 -> 5.7.1
Date: Mon, 06 Jan 2025 02:25:45 +0000
Message-ID: <370950.rc1903498386@nixpkgs.nixlore.dev>
In-Reply-To: <370950.patch.c0ff0651a958@nixpkgs.nixlore.dev>
References: <370950@nixpkgs.nixlore.dev> <370950.patch.c0ff0651a958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370950#discussion_r1903498386
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdav/package.nix b/pkgs/by-name/we/webdav/package.nix
> @@ -2,13 +2,13 @@
> [...]
>    pname = "webdav";
> -  version = "5.7.0";
> +  version = "5.7.1";
>  
>    src = fetchFromGitHub {
>      owner = "hacdias";
>      repo = "webdav";
>      rev = "v${version}";

rev -> tag

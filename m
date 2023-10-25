From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.pygls: 1.0.2 -> 1.1.1
Date: Wed, 25 Oct 2023 06:39:58 +0000
Message-ID: <262733.rc1371227847@nixpkgs.nixlore.dev>
In-Reply-To: <262733.rc1371206859@nixpkgs.nixlore.dev>
References: <262733@nixpkgs.nixlore.dev> <262733.rc1371206859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262733#discussion_r1371227847
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
> @@ -16,16 +16,16 @@
>  
>  buildPythonPackage rec {
>    pname = "jedi-language-server";
> -  version = "0.41.0";
> +  version = "0.41.2-dev";

Mark this as `0.41.x-unstable-xxxx-xx-xx`.

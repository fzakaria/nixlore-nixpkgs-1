From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server
Date: Tue, 23 Jan 2024 21:12:56 +0000
Message-ID: <283304.rc1464001253@nixpkgs.nixlore.dev>
In-Reply-To: <283304.patch.f1d1efdc0515@nixpkgs.nixlore.dev>
References: <283304@nixpkgs.nixlore.dev> <283304.patch.f1d1efdc0515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283304#discussion_r1464001253
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/jdt-language-server/default.nix b/pkgs/development/tools/language-servers/jdt-language-server/default.nix
> @@ -7,12 +7,12 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "jdt-language-server";
> -  version = "1.26.0";
> -  timestamp = "202307271613";
> +  version = "1.31.0";

Please rename your commit title to: `jdt-language-server: 1.26.0 -> 1.31.0`

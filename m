From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Fri, 27 Dec 2024 00:48:53 +0000
Message-ID: <368177.rc1898164184@nixpkgs.nixlore.dev>
In-Reply-To: <368177.r2523558099@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev> <368177.r2523558099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#discussion_r1898164184
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_jk/default.nix b/pkgs/servers/http/apache-modules/mod_jk/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "apache";
>      repo = "tomcat-connectors";
> -    rev = "refs/tags/JK_${lib.replaceStrings [ "." ] [ "_" ] version}";
> +    tag = "JK_${lib.replaceStrings [ "." ] [ "_" ] version}";

wow

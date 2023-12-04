From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-c: switch links over to github
Date: Mon, 04 Dec 2023 21:12:10 +0000
Message-ID: <270569.rc1414505974@nixpkgs.nixlore.dev>
In-Reply-To: <270569.rc1412911127@nixpkgs.nixlore.dev>
References: <270569@nixpkgs.nixlore.dev> <270569.rc1412911127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270569#discussion_r1414505974
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
> @@ -14,7 +14,7 @@ in stdenv.mkDerivation {
>    inherit version;
>  
>    src = fetchurl {
> -    url = "https://downloads.mariadb.com/Connectors/c/connector-c-${version}/mariadb-connector-c-${version}-src.tar.gz";
> +    url = "https://github.com/mariadb-corporation/mariadb-connector-c/archive/refs/tags/v${version}.tar.gz";

Sounds good! Switched to `fetchFromGitHub`.

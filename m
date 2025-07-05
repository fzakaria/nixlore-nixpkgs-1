From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cassandra.tests: fix the eval
Date: Sat, 05 Jul 2025 06:03:10 +0000
Message-ID: <422612.rc2186809930@nixpkgs.nixlore.dev>
In-Reply-To: <422612.rc2186786703@nixpkgs.nixlore.dev>
References: <422612@nixpkgs.nixlore.dev> <422612.rc2186786703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422612#discussion_r2186809930
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
> @@ -118,7 +118,7 @@ stdenv.mkDerivation rec {
>    passthru = {
>      tests =
>        let
> -        test = nixosTests."cassandra_${generation}";
> +        test = nixosTests.cassandra;

@trofi @roberth Do we still want this generation logic?

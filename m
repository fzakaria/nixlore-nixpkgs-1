From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.postgresql: fix build
Date: Sun, 29 Sep 2024 18:21:59 +0000
Message-ID: <345289.rc1780103304@nixpkgs.nixlore.dev>
In-Reply-To: <345289.patch.a77adf3285ce@nixpkgs.nixlore.dev>
References: <345289@nixpkgs.nixlore.dev> <345289.patch.a77adf3285ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345289#discussion_r1780103304
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -212,6 +212,7 @@ let
>              fi
>            done
>          fi
> +      '' + ''

Ah, I guess this will introduce a blank line... so that would still cause rebuilds.

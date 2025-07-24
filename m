From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oslo-db: 17.2.1 -> 17.3.0
Date: Thu, 24 Jul 2025 08:05:55 +0000
Message-ID: <424660.rc2227771185@nixpkgs.nixlore.dev>
In-Reply-To: <424660.patch.40374217e3a2@nixpkgs.nixlore.dev>
References: <424660@nixpkgs.nixlore.dev> <424660.patch.40374217e3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424660#discussion_r2227771185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oslo-db/default.nix b/pkgs/development/python-modules/oslo-db/default.nix
> @@ -51,13 +51,15 @@ buildPythonPackage rec {
>      oslo-context
>      oslotest
>      stestr
> -    psycopg2
> +    psycopg2-binary

We don't want to use the binary variant but patch instead it to the normal variant.

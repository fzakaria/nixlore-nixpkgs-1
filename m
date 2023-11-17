From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-ldap: 3.4.3 -> 3.4.4
Date: Fri, 17 Nov 2023 23:33:48 +0000
Message-ID: <268179.rc1397990801@nixpkgs.nixlore.dev>
In-Reply-To: <268179.patch.31a8e9236733@nixpkgs.nixlore.dev>
References: <268179@nixpkgs.nixlore.dev> <268179.patch.31a8e9236733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268179#discussion_r1397990801
X-GitHub-Login: atalii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
> @@ -2,27 +2,41 @@
> [...]
>  , cyrus_sasl
> +
> +# dependencies
> +, pyasn1
> +, pyasn1-modules
> +
> +# tests
> +, pytestCheckHook

Probably best to remove whitespace and comments here for the same reason.

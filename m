From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lldap: rust 1.80 compatibility
Date: Sat, 10 Aug 2024 11:10:58 +0000
Message-ID: <333125.rc1712625492@nixpkgs.nixlore.dev>
In-Reply-To: <333125.rc1709014485@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev> <333125.rc1709014485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125#discussion_r1712625492
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -20,28 +20,31 @@ let
>  
>    commonDerivationAttrs = rec {
>      pname = "lldap";
> -    version = "0.5.0";
> +    version = "0.5.1-alpha-6aa930";

ok, is this in an RFC somewhere?

From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lldap: rust 1.80 compatibility
Date: Thu, 08 Aug 2024 10:06:28 +0000
Message-ID: <333125.rc1709131131@nixpkgs.nixlore.dev>
In-Reply-To: <333125.rc1709014485@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev> <333125.rc1709014485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125#discussion_r1709131131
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

I can see the timestamp instead of commit hash. But as for the version number, lldap on `main` designates itself `0.5.1-alpha` in the lock file. Shouldn't we follow that in this case?

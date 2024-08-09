From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lldap: rust 1.80 compatibility
Date: Fri, 09 Aug 2024 11:55:22 +0000
Message-ID: <333125.rc1711330500@nixpkgs.nixlore.dev>
In-Reply-To: <333125.rc1709014485@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev> <333125.rc1709014485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125#discussion_r1711330500
X-GitHub-Login: SuperSandro2000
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

 The format we decided to use depends on the last released tag plus the date, so we don't need to check if upstream decided to call their devel version something something.

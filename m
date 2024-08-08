From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lldap: rust 1.80 compatibility
Date: Thu, 08 Aug 2024 10:10:01 +0000
Message-ID: <333125.rc1709137104@nixpkgs.nixlore.dev>
In-Reply-To: <333125.rc1709014651@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev> <333125.rc1709014651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125#discussion_r1709137104
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -20,28 +20,31 @@ let
> [...]
>  
>      src = fetchFromGitHub {
>        owner = "lldap";
>        repo = "lldap";
> -      rev = "v${version}";
> -      hash = "sha256-2MEfwppkS9l3iHPNlkJB4tJnma0xMi0AckLv6wpzy1Y=";
> +      # rev = "v${version}";
> +      # hash = "";

Still hoping that we'll get a release soon ...

From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lldap: rust 1.80 compatibility
Date: Thu, 08 Aug 2024 10:50:21 +0000
Message-ID: <333125.rc1709208178@nixpkgs.nixlore.dev>
In-Reply-To: <333125.rc1709183807@nixpkgs.nixlore.dev>
References: <333125@nixpkgs.nixlore.dev> <333125.rc1709183807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333125#discussion_r1709208178
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -31,21 +32,28 @@ let
> [...]
>          "opaque-ke-0.6.1" = "sha256-99gaDv7eIcYChmvOKQ4yXuaGVzo2Q6BcgSQOzsLF+fM=";
>          "yew_form-0.1.8" = "sha256-1n9C7NiFfTjbmc9B5bDEnz7ZpYJo9ZT8/dioRXJ65hc=";
>        };
>      };
>  
> +    patches = [
> +      (fetchpatch {
> +        url = "https://github.com/lldap/lldap/pull/947.patch";

Still hoping that we get a release soon, but for now I've made your patch URL stable by referring to commits. No need to include that patch file.

From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 01:14:56 +0000
Message-ID: <345940.rc1785505375@nixpkgs.nixlore.dev>
In-Reply-To: <345940.patch.697e7c67db6a@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.patch.697e7c67db6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1785505375
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/outposts.nix b/pkgs/by-name/au/authentik/outposts.nix
> @@ -1,4 +1,4 @@
> -{ callPackage }: {
> -  ldap = callPackage ./ldap.nix { };
> -  radius = callPackage ./radius.nix { };
> +{ callPackage, authentik }: {
> +  ldap = callPackage ./ldap.nix { authentik = authentik; };

We probably should add the proxy outpost as well, should be simple enough.

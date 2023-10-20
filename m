From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trust-dns: rebrand as hickory-dns
Date: Fri, 20 Oct 2023 13:36:35 +0000
Message-ID: <262268.rc1366987339@nixpkgs.nixlore.dev>
In-Reply-To: <262268@nixpkgs.nixlore.dev>
References: <262268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262268#discussion_r1366987339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -127,6 +127,7 @@ in
>      (mkRemovedOptionModule [ "services" "tedicross" ] ''
>        The corresponding package was broken and removed from nixpkgs.
>      '')
> +    (mkRemovedOptionModule [ "services" "trust-dns" ] "Package has been completely rebranded by upstream as hickory-dns, and thus the service and the package were renamed in NixOS as well.")

Can't we make this a mkRenamedOption?

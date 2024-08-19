From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {liboop,lsh}: drop
Date: Mon, 19 Aug 2024 19:02:43 +0000
Message-ID: <334495.rc1722227246@nixpkgs.nixlore.dev>
In-Reply-To: <334495.patch.e959525e1547@nixpkgs.nixlore.dev>
References: <334495@nixpkgs.nixlore.dev> <334495.patch.e959525e1547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334495#discussion_r1722227246
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -37,6 +37,7 @@ in
>        The xow package was removed from nixpkgs. Upstream has deprecated
>        the project and users are urged to switch to xone.
>      '')
> +    (mkRemovedOptionModule [ "networking" "liboop" ] "The corresponding package was removed from nixpkgs.")

This should presumably be `[ "services" "lshd" ]`? Including the reasoning from the package removal would be good too.

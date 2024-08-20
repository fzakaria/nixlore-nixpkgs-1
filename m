From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {liboop,lsh}: drop
Date: Tue, 20 Aug 2024 01:19:19 +0000
Message-ID: <334495.rc1722565476@nixpkgs.nixlore.dev>
In-Reply-To: <334495.patch.e959525e1547@nixpkgs.nixlore.dev>
References: <334495@nixpkgs.nixlore.dev> <334495.patch.e959525e1547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334495#discussion_r1722565476
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -70,7 +70,8 @@ in
>      (mkRemovedOptionModule [ "services" "hydron" ] "The `services.hydron` module has been removed as the project has been archived upstream since 2022 and is affected by a severe remote code execution vulnerability.")
>      (mkRemovedOptionModule [ "services" "ihatemoney" ] "The ihatemoney module has been removed for lack of downstream maintainer")
>      (mkRemovedOptionModule [ "services" "kippo" ] "The corresponding package was removed from nixpkgs.")
> -    (mkRemovedOptionModule [ "services" "mailpile" ] "The corresponding package was removed from nixpkgs.")
> +    (mkRemovedOptionModule [ "services" "liboop" ] "The corresponding package was removed from nixpkgs.")
> +    (mkRemovedOptionModule [ "services" "mailpile" ] "The corresponding package was removed from nixpkgs as it had no maintainer in Nixpkgs and hasn't seen an upstream release in over a decades.")

Looks like this didn’t get patched correctly.

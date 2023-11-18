From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 12:12:43 +0000
Message-ID: <267640.rc1398198778@nixpkgs.nixlore.dev>
In-Reply-To: <267640.rc1398198707@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev> <267640.rc1398198707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#discussion_r1398198778
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -558,6 +558,9 @@ mapAliases ({
>    '';
>    linux_latest_hardened = linuxPackages_latest_hardened;
>  
> +  # Added 2023-11-15 - Convert to `throw` after 23.11 release
> +  linuxPackages_testing_bcachefs = linuxPackages_testing;

If you're referencing the test I did earlier, I removed the aliases and all-packages changes to test it.

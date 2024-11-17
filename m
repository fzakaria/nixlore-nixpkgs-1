From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove boot.loader.raspberryPi
Date: Sun, 17 Nov 2024 11:31:09 +0000
Message-ID: <356688.rc1845415043@nixpkgs.nixlore.dev>
In-Reply-To: <356688.rc1845414716@nixpkgs.nixlore.dev>
References: <356688@nixpkgs.nixlore.dev> <356688.rc1845414716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356688#discussion_r1845415043
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -20,6 +20,7 @@ in
>      (mkAliasOptionModuleMD [ "environment" "checkConfigurationOptions" ] [ "_module" "check" ])
>  
>      # Completely removed modules
> +    (mkRemovedOptionModule [ "boot" "loader" "raspberryPi" ] "The raspberryPi boot loader has been removed. See https://github.com/NixOS/nixpkgs/pull/241534 what to use instead.")

Uhm. You mean, something like "See X *on* what to use instead."?

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove boot.loader.raspberryPi
Date: Sun, 17 Nov 2024 11:19:55 +0000
Message-ID: <356688.rc1845413006@nixpkgs.nixlore.dev>
In-Reply-To: <356688.patch.8ca24a7a2b81@nixpkgs.nixlore.dev>
References: <356688@nixpkgs.nixlore.dev> <356688.patch.8ca24a7a2b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356688#discussion_r1845413006
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -20,6 +20,7 @@ in
>      (mkAliasOptionModuleMD [ "environment" "checkConfigurationOptions" ] [ "_module" "check" ])
>  
>      # Completely removed modules
> +    (mkRemovedOptionModule [ "boot" "loader" "raspberrypi" ] "The raspberrypi boot loader has been removed.")

```suggestion
    (mkRemovedOptionModule [ "boot" "loader" "raspberryPi" ] "The raspberryPi boot loader has been removed.")
```

It might also be nice to tell people what they should be using instead.

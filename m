From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 02 Jun 2025 10:38:45 +0000
Message-ID: <361571.rc2120739428@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.0b0066777218@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.0b0066777218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2120739428
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
> @@ -0,0 +1,259 @@
> [...]
> +    hash = "sha256-aEnv8Lhb5vf0yDyuriVTaUY1wcdVmTdqoK+KDHvT/Lw=";
> +  };
> +
> +  patches = [
> +    ./0001-Remove-sudo.patch
> +    ./0002-Remove-unsupported-commands.patch
> +    ./0003-Fix-redefinition-of-readonly-variable-utilsfile.patch
> +  ];

I see that the filenames are pretty self-explanatory already, but it would be a good idea to add a comment explaining why those patches are needed and if they need to be removed at the next bump.

From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 02 Jun 2025 10:39:33 +0000
Message-ID: <361571.rc2120742136@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.0b0066777218@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.0b0066777218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2120742136
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
> @@ -0,0 +1,259 @@
> [...]
> +    mkdir -p $scriptsDir
> +
> +    # The installation script is sourced by advanced/Scripts/webpage.sh
> +    cp --parents -r -t $scriptsDir/ 'automated install/' advanced/{Scripts,Templates}/
> +
> +    mkdir -p $out/bin
> +
> +    cp -t $out/bin pihole

Prefer a single line with `install`

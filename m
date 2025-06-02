From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 02 Jun 2025 10:35:25 +0000
Message-ID: <361571.rc2120729482@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.37d228752438@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.37d228752438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2120729482
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole-ftl/package.nix b/pkgs/by-name/pi/pihole-ftl/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  passthru.settingsTemplate = ./pihole.toml;
> +
> +  meta = with lib; {
> +    description = "Pi-hole FTL engine";
> +    homepage = "https://github.com/pi-hole/FTL";
> +    license = licenses.eupl12;
> +    maintainers = with maintainers; [ williamvds ];
> +    platforms = platforms.linux;

```suggestion
    license = lib.licenses.eupl12;
    maintainers = with lib.maintainers; [ williamvds ];
    platforms = lib.platforms.linux;
```

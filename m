From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Sat, 13 Apr 2024 07:47:41 +0000
Message-ID: <303764.rc1563844074@nixpkgs.nixlore.dev>
In-Reply-To: <303764.patch.d2c54b51ef49@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev> <303764.patch.d2c54b51ef49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#discussion_r1563844074
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-needsreboot/package.nix b/pkgs/by-name/ni/nixos-needsreboot/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-Q6eSB4jS+gy/zxSUy2x3MeWYrryvbo97UI8+5GSrvE0=";
> +
> +  meta = with lib; {
> +    description = "Determine if you need to reboot your NixOS machine";
> +    homepage = "https://github.com/thefossguy/nixos-needsrebuild";
> +    license = licenses.gpl2;

`gpl2` is deprecated. See https://github.com/NixOS/nixpkgs/blob/ac6c93e57592408c7fb65cfd35b3293435589089/lib/licenses.nix#L1273-L1312
Please select one from:
```
licenses.gpl2ClasspathPlus  licenses.gpl2Oss
licenses.gpl2Classpath      licenses.gpl2Only           licenses.gpl2Plus
```

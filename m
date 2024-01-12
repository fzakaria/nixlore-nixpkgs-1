From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pio: init at 0.4.0
Date: Fri, 12 Jan 2024 21:42:23 +0000
Message-ID: <280590.rc1450950862@nixpkgs.nixlore.dev>
In-Reply-To: <280590.patch.319edfa258f2@nixpkgs.nixlore.dev>
References: <280590@nixpkgs.nixlore.dev> <280590.patch.319edfa258f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280590#discussion_r1450950862
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pio/package.nix b/pkgs/by-name/pi/pio/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoHash = "sha256-jVOpk+Z3yEEoDexvxT9I0aVHJKVq47y8km/9ltoqrDA=";
> +
> +  meta = with lib; {
> +    description = "Utility to compress image files while maintaining quality";
> +    homepage = "https://github.com/siiptuo/pio";
> +    changelog = "https://github.com/siiptuo/pio/blob/${version}/CHANGELOG.md";
> +    license = licenses.agpl3Plus;
> +    platforms = platforms.linux;

```suggestion
```

Usually the default for Rust is fine here.

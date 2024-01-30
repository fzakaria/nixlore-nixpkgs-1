From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pio: init at 0.4.0
Date: Tue, 30 Jan 2024 09:25:59 +0000
Message-ID: <280590.rc1470839433@nixpkgs.nixlore.dev>
In-Reply-To: <280590.patch.319edfa258f2@nixpkgs.nixlore.dev>
References: <280590@nixpkgs.nixlore.dev> <280590.patch.319edfa258f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280590#discussion_r1470839433
X-GitHub-Login: h7x4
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
> +    maintainers = with maintainers; [ liassica ];

```suggestion
    maintainers = with maintainers; [ liassica ];
    mainProgram = "pio";
```

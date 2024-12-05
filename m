From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-native: init at 22.1.0.5
Date: Thu, 05 Dec 2024 11:49:20 +0000
Message-ID: <362014.rc1871234024@nixpkgs.nixlore.dev>
In-Reply-To: <362014.patch.ae435d0bac51@nixpkgs.nixlore.dev>
References: <362014@nixpkgs.nixlore.dev> <362014.patch.ae435d0bac51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362014#discussion_r1871234024
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgpu-native/package.nix b/pkgs/by-name/wg/wgpu-native/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    description = "Native WebGPU implementation based on wgpu-core";
> +    homepage = "https://github.com/gfx-rs/wgpu-native";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainers = with lib.maintainers; [ niklaskorz ];
> +    platforms = lib.platforms.all;

```suggestion
```

`rustPlatform` sets its available platforms

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-native: init at 22.1.0.5
Date: Thu, 05 Dec 2024 11:50:29 +0000
Message-ID: <362014.rc1871235428@nixpkgs.nixlore.dev>
In-Reply-To: <362014.patch.ae435d0bac51@nixpkgs.nixlore.dev>
References: <362014@nixpkgs.nixlore.dev> <362014.patch.ae435d0bac51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362014#discussion_r1871235428
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgpu-native/examples.nix b/pkgs/by-name/wg/wgpu-native/examples.nix
> @@ -0,0 +1,92 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Examples for the native WebGPU implementation based on wgpu-core";
> +    homepage = "https://github.com/gfx-rs/wgpu-native";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ niklaskorz ];
> +    platforms = lib.platforms.all;

```suggestion
  meta = wgpu-native.meta // {
    description = "Examples for the native WebGPU implementation based on wgpu-core";
```

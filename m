From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wgpu-native: init at 22.1.0.5
Date: Sun, 20 Oct 2024 10:04:00 +0000
Message-ID: <348084.rc1807751388@nixpkgs.nixlore.dev>
In-Reply-To: <348084.patch.1a01da569c6f@nixpkgs.nixlore.dev>
References: <348084@nixpkgs.nixlore.dev> <348084.patch.1a01da569c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348084#discussion_r1807751388
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgpu-native/package.nix b/pkgs/by-name/wg/wgpu-native/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  meta = {
> +    homepage = "https://wgpu.rs/";
> +    description = "Native headers and library of the Rust WebGPU API.";
> +    changelog = "https://github.com/gfx-rs/wgpu-native/releases/tag/v${version}";
> +    maintainers = with lib.maintainers; [ sbancuz ];
> +    license = with lib.licenses; [
> +      mit
> +      apsl20

```suggestion
      asl20
```

apsl is Apple source license

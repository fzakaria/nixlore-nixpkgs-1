From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an: init at 0.4.2
Date: Mon, 03 Jun 2024 08:38:31 +0000
Message-ID: <292948.rc1624037833@nixpkgs.nixlore.dev>
In-Reply-To: <292948.patch.767cf0c71478@nixpkgs.nixlore.dev>
References: <292948@nixpkgs.nixlore.dev> <292948.patch.767cf0c71478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292948#discussion_r1624037833
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an-unwrapped/package.nix b/pkgs/by-name/av/av1an-unwrapped/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pkg-config,
> +  ffmpeg,
> +  nasm,
> +  vapoursynth,
> +  libaom,
> +  rav1e,
> +}:
> +rustPlatform.buildRustPackage {

```suggestion
rustPlatform.buildRustPackage rec {
```

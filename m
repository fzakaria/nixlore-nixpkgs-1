From: "Artewald" <Artewald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.5.0 -> 2.7.0
Date: Sat, 04 Oct 2025 09:36:05 +0000
Message-ID: <412902.rc2403877620@nixpkgs.nixlore.dev>
In-Reply-To: <412902.rc2346930945@nixpkgs.nixlore.dev>
References: <412902@nixpkgs.nixlore.dev> <412902.rc2346930945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412902#discussion_r2403877620
X-GitHub-Login: Artewald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix b/pkgs/development/libraries/science/math/libtorch/binary-hashes.nix
> @@ -1,20 +1,20 @@
> [...]
> +  "2.7.0" = {
>      aarch64-darwin-cpu = {
> -      name = "libtorch-macos-arm64-2.5.0.zip";
> -      url = "https://download.pytorch.org/libtorch/cpu/libtorch-macos-arm64-2.5.0.zip";
> -      hash = "sha256-4d9YKUuvAESBeG/WCUsQfEHwdB2z34grnlwWslj4970=";
> +      name = "libtorch-macos-arm64-2.7.0.zip";
> +      url = "https://download.pytorch.org/libtorch/cpu/libtorch-macos-arm64-2.7.0.zip";
> +      sha256 = "1maj742qr4kvzlky8syg3n72xp2hqsskpfh7dwmx3986wj4m9hlr";

No, there's no particular reason for switching to sha256. Since, I am new to NixOS and nixpkgs, I struggled to do the upgrade, and so I tried many different things. In the end, I got it working using sha256.

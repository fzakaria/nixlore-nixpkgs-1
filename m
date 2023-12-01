From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] In-kernel Rust on Linux (Optional)
Date: Fri, 01 Dec 2023 10:45:32 +0000
Message-ID: <271222.rc1411925589@nixpkgs.nixlore.dev>
In-Reply-To: <271222.rc1411504112@nixpkgs.nixlore.dev>
References: <271222@nixpkgs.nixlore.dev> <271222.rc1411504112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271222#discussion_r1411925589
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -89,9 +92,7 @@ let
>  
>    # Combine the `features' attribute sets of all the kernel patches.
>    kernelFeatures = lib.foldr (x: y: (x.features or {}) // y) ({
> -    iwlwifi = true;
>      efiBootStub = true;
> -    needsCifsUtils = true;

See above.

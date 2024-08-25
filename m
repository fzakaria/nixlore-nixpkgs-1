From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {libav{,_{0_8,11,12}},keyfinder}: drop
Date: Sun, 25 Aug 2024 20:14:36 +0000
Message-ID: <337302.rc1730423786@nixpkgs.nixlore.dev>
In-Reply-To: <337302.patch.34334f147d48@nixpkgs.nixlore.dev>
References: <337302@nixpkgs.nixlore.dev> <337302.patch.34334f147d48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337302#discussion_r1730423786
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -750,6 +751,11 @@ mapAliases ({
>    lfs = dysk; # Added 2023-07-03
>    llvmPackages_rocm = throw "'llvmPackages_rocm' has been replaced with 'rocmPackages.llvm'"; # Added 2023-10-08
>    libAfterImage = throw "'libAfterImage' has been removed from nixpkgs, as it's no longer in development for a long time"; # Added 2024-06-01
> +  libav = throw "libav has been removed as it was insecure and abandoned upstream for over half a decade; please use FFmpeg"; # Added 2024-08-25

> please use ffmpeg

I beg you! xD

From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] av1an: init at 0.4.2
Date: Tue, 05 Mar 2024 00:25:09 +0000
Message-ID: <292948.rc1511972721@nixpkgs.nixlore.dev>
In-Reply-To: <292948.patch.767cf0c71478@nixpkgs.nixlore.dev>
References: <292948@nixpkgs.nixlore.dev> <292948.patch.767cf0c71478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292948#discussion_r1511972721
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an/package.nix b/pkgs/by-name/av/av1an/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +, libvpx, x264, x265, libvmaf, withAom ? true, # AV1 reference encoder
> +withSvtav1 ? false, # AV1 encoder/decoder (focused on speed and correctness)
> +withRav1e ? false, # AV1 encoder (focused on speed and safety)
> +withVpx ? true, # VP8 & VP9 de/encoding
> +withX264 ? true, # H.264/AVC encoder
> +withX265 ? true, # H.265/HEVC encoder
> +withVmaf ? false, # Perceptual video quality assessment algorithm
> +}:

same as above, one argument per line.  additionally, try not to mix the comma-first and comma-last styles

From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: general option improvements
Date: Thu, 18 Jan 2024 19:55:34 +0000
Message-ID: <281605.rc1457917670@nixpkgs.nixlore.dev>
In-Reply-To: <281605.rc1457693058@nixpkgs.nixlore.dev>
References: <281605@nixpkgs.nixlore.dev> <281605.rc1457693058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281605#discussion_r1457917670
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -85,23 +85,23 @@
>  , withV4l2M2m ? withV4l2
>  , withVaapi ? withHeadlessDeps && (with stdenv; isLinux || isFreeBSD) # Vaapi hardware acceleration
>  , withVdpau ? withSmallDeps # Vdpau hardware acceleration
> -, withVidStab ? withFullDeps # Video stabilization
> -, withVmaf ? withFullDeps && withGPLv3 && !stdenv.isAarch64 # Netflix's VMAF (Video Multi-Method Assessment Fusion)
> -, withVoAmrwbenc ? withFullDeps # AMR-WB encoder
> +, withVidStab ? withFullDeps && withGPL # Video stabilization
> +, withVmaf ? withFullDeps && !stdenv.isAarch64 # Netflix's VMAF (Video Multi-Method Assessment Fusion)

Noted will rebase when that gets merged

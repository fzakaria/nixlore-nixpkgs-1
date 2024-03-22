From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernel: fix builds for linux_lqx and linux_{4_19,5_4}_hardened
Date: Fri, 22 Mar 2024 13:56:17 +0000
Message-ID: <298049.rc1535628004@nixpkgs.nixlore.dev>
In-Reply-To: <298049.patch.7feed2294696@nixpkgs.nixlore.dev>
References: <298049@nixpkgs.nixlore.dev> <298049.patch.7feed2294696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298049#discussion_r1535628004
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk-kmods/default.nix b/pkgs/os-specific/linux/dpdk-kmods/default.nix
> @@ -32,6 +32,5 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2Only;
>      maintainers = [ maintainers.mic92 ];
>      platforms = platforms.linux;
> -    broken = kernel.isHardened;

Intended?

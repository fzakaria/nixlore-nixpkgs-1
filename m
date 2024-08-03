From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_8,linux_6_9: remove
Date: Sat, 03 Aug 2024 13:08:15 +0000
Message-ID: <331717.rc1702759450@nixpkgs.nixlore.dev>
In-Reply-To: <331717.patch.ba0d495264c6@nixpkgs.nixlore.dev>
References: <331717@nixpkgs.nixlore.dev> <331717.patch.ba0d495264c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331717#discussion_r1702759450
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -279,8 +257,6 @@ in {
>      linux_5_15_hardened = hardenedKernelFor kernels.linux_5_15 { };
>      linux_6_1_hardened = hardenedKernelFor kernels.linux_6_1 { };
>      linux_6_6_hardened = hardenedKernelFor kernels.linux_6_6 { };
> -    linux_6_8_hardened = hardenedKernelFor kernels.linux_6_8 { };
> -    linux_6_9_hardened = hardenedKernelFor kernels.linux_6_9 { };

I'm sorry I didn't notice it earlier, but for the _hardened we also have `throws` in this file that are still missing for 6.8/6.9.

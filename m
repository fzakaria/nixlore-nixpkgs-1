From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 2.0.6 -> 2.0.7
Date: Tue, 25 Mar 2025 17:45:16 +0000
Message-ID: <393130.rc2012622503@nixpkgs.nixlore.dev>
In-Reply-To: <393130.patch.22e7be86f4b5@nixpkgs.nixlore.dev>
References: <393130@nixpkgs.nixlore.dev> <393130.patch.22e7be86f4b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393130#discussion_r2012622503
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
> @@ -84,17 +84,6 @@
> [...]
> -  # only redfish for x86_64
> -  haveRedfish = stdenv.hostPlatform.isx86_64;
> -
> -  # only use msr if x86 (requires cpuid)
> -  haveMSR = isx86;
> -
> -  # # Currently broken on Aarch64
> -  # haveFlashrom = isx86;

What happened to these?
I'm on mobile, so I couldn't check the upstream diff yet.

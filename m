From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 2.0.6 -> 2.0.7
Date: Tue, 25 Mar 2025 17:46:23 +0000
Message-ID: <393130.rc2012624138@nixpkgs.nixlore.dev>
In-Reply-To: <393130.rc2012622503@nixpkgs.nixlore.dev>
References: <393130@nixpkgs.nixlore.dev> <393130.rc2012622503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393130#discussion_r2012624138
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

Sorry, just saw the discussion above now. These were removed upstream?

From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: 4.5.0 -> 4.6.2 (4.6.0 on i686-linux)
Date: Sun, 05 Nov 2023 01:49:30 +0000
Message-ID: <265547.rc1382491481@nixpkgs.nixlore.dev>
In-Reply-To: <265547.rc1382491091@nixpkgs.nixlore.dev>
References: <265547@nixpkgs.nixlore.dev> <265547.rc1382491091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265547#discussion_r1382491481
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -55,9 +54,6 @@ stdenv.mkDerivation rec {
>  
>    src = ovftoolSource;
>  
> -  # Maintainers: try downloading a NixOS OVA and run the following to test:
> -  # `./result/bin/ovftool https://channels.nixos.org/nixos-unstable/latest-nixos-x86_64-linux.ova nixos.ovf`
> -  # Some dependencies are not loaded until operations actually occur!

Yeah, this was prior to us having an installCheckPhase.

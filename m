From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.legacy_535: 535.154.05 -> 535.216.01
Date: Sun, 03 Nov 2024 13:35:55 +0000
Message-ID: <352468.rc1826984366@nixpkgs.nixlore.dev>
In-Reply-To: <352468.rc1826956628@nixpkgs.nixlore.dev>
References: <352468@nixpkgs.nixlore.dev> <352468.rc1826956628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352468#discussion_r1826984366
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -115,14 +115,12 @@ rec {
> [...]
> -    version = "535.154.05";
> -    sha256_64bit = "sha256-fpUGXKprgt6SYRDxSCemGXLrEsIA6GOinp+0eGbqqJg=";
> -    sha256_aarch64 = "sha256-G0/GiObf/BZMkzzET8HQjdIcvCSqB1uhsinro2HLK9k=";
> -    openSha256 = "sha256-wvRdHguGLxS0mR06P5Qi++pDJBCF8pJ8hr4T8O6TJIo=";
> -    settingsSha256 = "sha256-9wqoDEWY4I7weWW05F4igj1Gj9wjHsREFMztfEmqm10=";
> -    persistencedSha256 = "sha256-d0Q3Lk80JqkS1B54Mahu2yY/WocOqFFbZVBh+ToGhaE=";
> -
> -    patches = [ rcu_patch ];

https://github.com/NixOS/nixpkgs/pull/352468#issuecomment-2448543129

Yup

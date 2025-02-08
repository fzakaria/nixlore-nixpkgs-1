From: "Panakotta00" <Panakotta00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: 3.07.1 -> 3.15.2
Date: Sat, 08 Feb 2025 14:46:24 +0000
Message-ID: <334459.rc1947838057@nixpkgs.nixlore.dev>
In-Reply-To: <334459.rc1873014473@nixpkgs.nixlore.dev>
References: <334459@nixpkgs.nixlore.dev> <334459.rc1873014473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334459#discussion_r1947838057
X-GitHub-Login: Panakotta00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrplay/default.nix b/pkgs/applications/radio/sdrplay/default.nix
> @@ -1,32 +1,32 @@
> [...]
> -    x86_64 = {
> -      url = "https://www.sdrplay.com/software/SDRplay_RSP_API-Linux-${version}.run";
> -      sha256 = "1a25c7rsdkcjxr7ffvx2lwj7fxdbslg9qhr8ghaq1r53rcrqgzmf";
> -    };
> -
> -    i686 = x86_64;
> -  };
> +  udev_rules = writeText "66-sdrplay.rules" ''

https://www.sdrplay.com/software/SDRplay_RSP_API-Linux-3.15.2.run
Within  `./install_lib.sh` there is a section containing those udev rules.

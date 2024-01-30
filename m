From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] drbd: 9.19.1 -> 9.27.0 (utils), 9.2.7 kernel driver added
Date: Tue, 30 Jan 2024 09:44:02 +0000
Message-ID: <278984.rc1470880191@nixpkgs.nixlore.dev>
In-Reply-To: <278984.patch.66d312f8a16b@nixpkgs.nixlore.dev>
References: <278984@nixpkgs.nixlore.dev> <278984.patch.66d312f8a16b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278984#discussion_r1470880191
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/drbd/utils.nix b/pkgs/os-specific/linux/drbd/utils.nix
> @@ -22,23 +24,24 @@
> [...]
> -  version = "9.19.1";
> +  version = "9.27.0";
>  
>    src = fetchurl {
>      url = "https://pkg.linbit.com/downloads/drbd/utils/${pname}-utils-${version}.tar.gz";
> -    sha256 = "1l99kcrb0j85wxxmrdihpx9bk1a4sdi7wlp5m1x5l24k8ck1m5cf";
> +    sha256 = "1qwdrjrgas8z8vc6c85xcrqaczjwyqd61yig01n44wa5z0j3v4aq";
>    };

this commit should be called `drbd: 9.19.1 -> 9.27.0`

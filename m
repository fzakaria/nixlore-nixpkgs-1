From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flac: 1.4.3 -> 1.5.0; modernize derivation
Date: Tue, 11 Feb 2025 19:58:39 +0000
Message-ID: <381219.rc1951513796@nixpkgs.nixlore.dev>
In-Reply-To: <381219.patch.233cd3ff59f2@nixpkgs.nixlore.dev>
References: <381219@nixpkgs.nixlore.dev> <381219.patch.233cd3ff59f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381219#discussion_r1951513796
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
> @@ -1,62 +1,74 @@
> [...]
>    CFLAGS = [
>      "-O3"
>      "-funroll-loops"
>    ];
>    CXXFLAGS = [ "-O3" ];
>  
> -  # doCheck = true; # takes lots of time
> +  doCheck = false; # takes lots of time

I don’t know why it ended up being commented, but if the tests were enabled previously, why disable them now?

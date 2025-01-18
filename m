From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weasis: 4.4.0 -> 4.5.1
Date: Sat, 18 Jan 2025 17:46:17 +0000
Message-ID: <374839.rc1921116757@nixpkgs.nixlore.dev>
In-Reply-To: <374839.patch.bd517c043576@nixpkgs.nixlore.dev>
References: <374839@nixpkgs.nixlore.dev> <374839.patch.bd517c043576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374839#discussion_r1921116757
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18577,7 +18577,7 @@ with pkgs;
>    };
>  
>    weasis = callPackage ../by-name/we/weasis/package.nix {
> -    jre = jdk21;
> +    jre = jdk23;

The package refuses to build with JDK 21 (claiming that JDK 21 is too old) and JDK 22 has reached end-of-life, so JDK 23 is the only thing that works.

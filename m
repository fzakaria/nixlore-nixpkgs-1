From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chow-multitool: init at 1.1.0
Date: Fri, 21 Feb 2025 18:12:11 +0000
Message-ID: <383187.rc1965970069@nixpkgs.nixlore.dev>
In-Reply-To: <383187.patch.cddf315fe3ee@nixpkgs.nixlore.dev>
References: <383187@nixpkgs.nixlore.dev> <383187.patch.cddf315fe3ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383187#discussion_r1965970069
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chow-multitool/package.nix b/pkgs/by-name/ch/chow-multitool/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_AR=${stdenv.cc.cc}/bin/gcc-ar"
> +    "-DCMAKE_RANLIB=${stdenv.cc.cc}/bin/gcc-ranlib"
> +    "-DCMAKE_NM=${stdenv.cc.cc}/bin/gcc-nm"
> +  ];
> +
> +  cmakeBuildType = "Release";
> +

```suggestion
```
That's default.

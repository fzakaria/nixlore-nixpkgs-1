From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codd: init at 0.1.6
Date: Sun, 10 Nov 2024 13:49:18 +0000
Message-ID: <338660.rc1835701165@nixpkgs.nixlore.dev>
In-Reply-To: <338660.rc1835677990@nixpkgs.nixlore.dev>
References: <338660@nixpkgs.nixlore.dev> <338660.rc1835677990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338660#discussion_r1835701165
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6130,6 +6130,8 @@ with pkgs;
>    clangStdenv = if stdenv.cc.isClang then stdenv else lowPrio llvmPackages.stdenv;
>    libcxxStdenv = if stdenv.hostPlatform.isDarwin then stdenv else lowPrio llvmPackages.libcxxStdenv;
>  
> +  codd = haskell.lib.compose.justStaticExecutables (haskellPackages.callPackage ../development/tools/database/codd { });

Thanks. I followed the pkgs/by-name README and some other packages as examples. I hope I did the right thing.

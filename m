From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: Replace vendored Qt plugins with symlinks
Date: Thu, 07 Dec 2023 21:30:23 +0000
Message-ID: <271923.rc1419682001@nixpkgs.nixlore.dev>
In-Reply-To: <271923.rc1413458262@nixpkgs.nixlore.dev>
References: <271923@nixpkgs.nixlore.dev> <271923.rc1413458262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271923#discussion_r1419682001
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -252,14 +252,29 @@ backendStdenv.mkDerivation rec {
>        mv pkg/builds/nsight_systems/target-linux-x64 $out/target-linux-x64
>        mv pkg/builds/nsight_systems/host-linux-x64 $out/host-linux-x64
>        rm $out/host-linux-x64/libstdc++.so*
> +

Good question! Fixed.

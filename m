From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd.sys: fix build
Date: Sat, 18 Nov 2023 04:50:22 +0000
Message-ID: <268204.rc1398081603@nixpkgs.nixlore.dev>
In-Reply-To: <268204.rc1398067935@nixpkgs.nixlore.dev>
References: <268204@nixpkgs.nixlore.dev> <268204.rc1398067935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268204#discussion_r1398081603
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/cvs/default.nix b/pkgs/applications/version-management/cvs/default.nix
> @@ -40,10 +40,6 @@ stdenv.mkDerivation rec {
>      "AR=${stdenv.cc.targetPrefix}ar"
>    ];
>  
> -  env = lib.optionalAttrs stdenv.cc.isClang {

Changed and ofborg now succeeds in building the package.

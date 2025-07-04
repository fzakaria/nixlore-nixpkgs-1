From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages: remove --replace in some non-trivial cases
Date: Fri, 04 Jul 2025 14:22:17 +0000
Message-ID: <422428.rc2185492822@nixpkgs.nixlore.dev>
In-Reply-To: <422428.patch.13ff16a2f34a@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev> <422428.patch.13ff16a2f34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428#discussion_r2185492822
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rpy2/default.nix b/pkgs/development/python-modules/rpy2/default.nix
> @@ -44,8 +51,7 @@ buildPythonPackage rec {
>    ];
>  
>    postPatch = ''
> -    substituteInPlace 'rpy2/rinterface_lib/embedded.py' --replace '@NIX_R_LIBS_SITE@' "$R_LIBS_SITE"
> -    substituteInPlace 'requirements.txt' --replace 'pytest' ""

This was no longer needed.

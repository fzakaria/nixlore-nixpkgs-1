From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalene: 1.5.49 -> 1.5.51
Date: Sat, 01 Feb 2025 23:38:56 +0000
Message-ID: <376439.rc1938366224@nixpkgs.nixlore.dev>
In-Reply-To: <376439.patch.e5666a0ae949@nixpkgs.nixlore.dev>
References: <376439@nixpkgs.nixlore.dev> <376439.patch.e5666a0ae949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376439#discussion_r1938366224
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -109,5 +109,6 @@ buildPythonPackage rec {
>      mainProgram = "scalene";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ sarahec ];
> +    platforms = [ "x86_64-linux" ];

The software is advertised to be compatible with MacOS and ARM-linux too.
If our package is not working for those platforms, you would need to add them to `badPlatforms` instead and add comments explaining why/how it fails.

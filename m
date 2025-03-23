From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piston-cli: modernize
Date: Sun, 23 Mar 2025 14:22:00 +0000
Message-ID: <389827.rc2009130528@nixpkgs.nixlore.dev>
In-Reply-To: <389827.patch.fb2a9622a16c@nixpkgs.nixlore.dev>
References: <389827@nixpkgs.nixlore.dev> <389827.patch.fb2a9622a16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389827#discussion_r2009130528
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piston-cli/package.nix b/pkgs/by-name/pi/piston-cli/package.nix
> @@ -18,9 +18,7 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-5S+1YGoPMprWnlsTGGPHtlQT974TsFgct3jVPngTT1k=";
>    };
>  
> -  build-system = [
> -    python3Packages.poetry-core
> -  ];
> +  build-system = [ python3Packages.poetry-core ];

Honestly, I don't feel too good about this change.
Expending the list over multiple lines enhances future diffs when adding build dependencies.

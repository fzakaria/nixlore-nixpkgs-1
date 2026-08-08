From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ctranslate2: respect cudaSupport
Date: Sat, 08 Aug 2026 22:30:10 +0000
Message-ID: <398840.rc3741811982@nixpkgs.nixlore.dev>
In-Reply-To: <398840.patch.7183f3587813@nixpkgs.nixlore.dev>
References: <398840@nixpkgs.nixlore.dev> <398840.patch.7183f3587813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398840#discussion_r3741811982
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ctranslate2/default.nix b/pkgs/development/python-modules/ctranslate2/default.nix
> @@ -37,14 +45,18 @@ buildPythonPackage rec {
> [...]
>      numpy
>      pyyaml
>    ];
>  
> -  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
> +  cmakeFlags = [
> +    # "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
> +  ];

Can be removed I guess.

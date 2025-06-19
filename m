From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rlcard: fix build
Date: Thu, 19 Jun 2025 07:01:03 +0000
Message-ID: <417828.rc2156286552@nixpkgs.nixlore.dev>
In-Reply-To: <417828.rc2155592359@nixpkgs.nixlore.dev>
References: <417828@nixpkgs.nixlore.dev> <417828.rc2155592359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417828#discussion_r2156286552
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rlcard/default.nix b/pkgs/development/python-modules/rlcard/default.nix
> @@ -34,6 +34,15 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  # AttributeError: 'numpy.ndarray' object has no attribute 'tostring'

Done: https://github.com/datamllab/rlcard/pull/328. I added a comment in the derivation.

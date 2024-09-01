From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python312Packages.pysmi: 0.3.4 -> 1.4.4; python312Packages.pysnmp: 4.4.2 -> 6.2.5
Date: Sun, 01 Sep 2024 15:37:35 +0000
Message-ID: <338806.rc1740149699@nixpkgs.nixlore.dev>
In-Reply-To: <338806.rc1740127419@nixpkgs.nixlore.dev>
References: <338806@nixpkgs.nixlore.dev> <338806.rc1740127419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338806#discussion_r1740149699
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atenpdu/default.nix b/pkgs/development/python-modules/atenpdu/default.nix
> @@ -20,11 +20,16 @@ buildPythonPackage rec {
>      hash = "sha256-KzRoE4tE/tQkKYroq5PbWKREmEl8AwbIOg3IHRZZtsQ=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail pysnmp-lextudio pysnmp

No energy for such a refactor right now.

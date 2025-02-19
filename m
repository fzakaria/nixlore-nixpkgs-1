From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mitmproxy: 11.0.2 -> 11.1.3; python3Packages.mitmproxy-rs: 0.10.7 -> 0.11.5; python3Packages.mitmproxy-linux: init at 0.11.5
Date: Wed, 19 Feb 2025 17:10:03 +0000
Message-ID: <373425.rc1962069559@nixpkgs.nixlore.dev>
In-Reply-To: <373425.patch.cdc2ee0cd494@nixpkgs.nixlore.dev>
References: <373425@nixpkgs.nixlore.dev> <373425.patch.cdc2ee0cd494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373425#discussion_r1962069559
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-macos/default.nix b/pkgs/development/python-modules/mitmproxy-macos/default.nix
> @@ -18,9 +18,11 @@ buildPythonPackage rec {
>      format = "wheel";
>      dist = "py3";
>      python = "py3";
> -    hash = "sha256-Q19gQF6qnoF0TDmeZIxu90A5/ur7N7sDcoeBi2LaNrg=";
> +    hash = "sha256-j3qqZGrMZLpHkKf01Gy5+/18sEEbm3pWfbBASGS/8o0=";
>    };
>  
> +  doCheck = false;

Add a comment justifying why you are disabling the tests please.

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mitmproxy: 11.0.2 -> 11.1.3; python3Packages.mitmproxy-rs: 0.10.7 -> 0.11.5; python3Packages.mitmproxy-linux: init at 0.11.5
Date: Wed, 19 Feb 2025 17:10:19 +0000
Message-ID: <373425.rc1962069977@nixpkgs.nixlore.dev>
In-Reply-To: <373425.patch.cdc2ee0cd494@nixpkgs.nixlore.dev>
References: <373425@nixpkgs.nixlore.dev> <373425.patch.cdc2ee0cd494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373425#discussion_r1962069977
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-macos/default.nix b/pkgs/development/python-modules/mitmproxy-macos/default.nix
> @@ -7,7 +7,7 @@
>  
>  buildPythonPackage rec {
>    pname = "mitmproxy-macos";
> -  version = "0.9.2";
> +  version = "0.11.5";
>    format = "wheel";
>  
>    disabled = pythonOlder "3.10";

This can be removed as 3.10 is an old version.

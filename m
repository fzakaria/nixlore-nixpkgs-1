From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Fri, 08 Nov 2024 08:08:10 +0000
Message-ID: <323382.rc1833886000@nixpkgs.nixlore.dev>
In-Reply-To: <323382.rc1832814158@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.rc1832814158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1833886000
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix b/pkgs/development/python-modules/mozjpeg_lossless_optimization/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nixosTests,
> +  buildPythonPackage,
> +  mozjpeg,
> +  cmake,
> +}:
> +buildPythonPackage rec {
> +  pname = "mozjpeg_lossless_optimization";
> +  version = "1.1.3";

^ I would still recommend this

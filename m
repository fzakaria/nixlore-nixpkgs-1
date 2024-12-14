From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycdc: init at 0-unstable-2024-10-13
Date: Sat, 14 Dec 2024 01:10:56 +0000
Message-ID: <364760.rc1884694339@nixpkgs.nixlore.dev>
In-Reply-To: <364760.rc1883349920@nixpkgs.nixlore.dev>
References: <364760@nixpkgs.nixlore.dev> <364760.rc1883349920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364760#discussion_r1884694339
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pycdc/package.nix b/pkgs/by-name/py/pycdc/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pycdc";
> +  version = "unstable-2024-10-13";

Right. Fixed both.

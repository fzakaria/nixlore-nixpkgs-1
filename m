From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygeocodio: init at 1.4.0
Date: Fri, 17 Jan 2025 14:04:37 +0000
Message-ID: <371964.rc1920240289@nixpkgs.nixlore.dev>
In-Reply-To: <371964.rc1917936015@nixpkgs.nixlore.dev>
References: <371964@nixpkgs.nixlore.dev> <371964.rc1917936015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371964#discussion_r1920240289
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygeocodio/default.nix b/pkgs/development/python-modules/pygeocodio/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pygeocodio";
> +  version = "1.4.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Yes, `fetchPypi` should remain a plan B. Thanks for having adapted.

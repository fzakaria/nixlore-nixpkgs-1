From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Tue, 29 Apr 2025 07:47:08 +0000
Message-ID: <402608.rc2065720018@nixpkgs.nixlore.dev>
In-Reply-To: <402608.rc2064962706@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.rc2064962706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2065720018
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  lib,
> +  python3Packages,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "Satochip-Utils";
> +  version = "0.3.0-beta";

My bad just missing setuptools

From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.highctidh: init at 1.0.2025051200
Date: Tue, 29 Apr 2025 16:48:19 +0000
Message-ID: <402850.rc2066961591@nixpkgs.nixlore.dev>
In-Reply-To: <402850.patch.48ad608c3b41@nixpkgs.nixlore.dev>
References: <402850@nixpkgs.nixlore.dev> <402850.patch.48ad608c3b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402850#discussion_r2066961591
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/highctidh/default.nix b/pkgs/development/python-modules/highctidh/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  setuptools,
> +  pytestCheckHook,
> +  fetchgit,
> +}:
> +buildPythonPackage rec {
> +  pname = "highctidh";

Please change the commit and PR names to `python3Packages.highctidh`, else Ofborg [won't be able to find the package](https://github.com/NixOS/nixpkgs/pull/402850/checks?check_run_id=41362531529).

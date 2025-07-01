From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyscf: fixes
Date: Tue, 01 Jul 2025 06:02:52 +0000
Message-ID: <421373.rc2176499890@nixpkgs.nixlore.dev>
In-Reply-To: <421373.patch.147d2f07d142@nixpkgs.nixlore.dev>
References: <421373@nixpkgs.nixlore.dev> <421373.patch.147d2f07d142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421373#discussion_r2176499890
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -87,6 +93,11 @@ buildPythonPackage rec {
>      "test_collinear_kgks_gga"
>      "test_libxc_gga_deriv4"
>      "test_sacasscf_grad"
> +    "test_rdm_trace"

Those are also fixed by #420916 and I think the latter two don't need to be disabled with its fix.

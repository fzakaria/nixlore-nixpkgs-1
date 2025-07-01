From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyscf: fixes
Date: Tue, 01 Jul 2025 15:13:32 +0000
Message-ID: <421373.rc2177869891@nixpkgs.nixlore.dev>
In-Reply-To: <421373.rc2176499890@nixpkgs.nixlore.dev>
References: <421373@nixpkgs.nixlore.dev> <421373.rc2176499890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421373#discussion_r2177869891
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -87,6 +93,11 @@ buildPythonPackage rec {
>      "test_collinear_kgks_gga"
>      "test_libxc_gga_deriv4"
>      "test_sacasscf_grad"
> +    "test_rdm_trace"

Looks like #420916 will close down three of my PRs. The `plotly` and `chart-studio` PR is still viable.

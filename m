From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maturin: adopt; refactor; modernize
Date: Wed, 12 Jun 2024 08:20:54 +0000
Message-ID: <319173.rc1636031128@nixpkgs.nixlore.dev>
In-Reply-To: <319173.patch.10516a7c63d4@nixpkgs.nixlore.dev>
References: <319173@nixpkgs.nixlore.dev> <319173.patch.10516a7c63d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319173#discussion_r1636031128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maturin/pyo3-test/generic.nix b/pkgs/by-name/ma/maturin/pyo3-test/generic.nix
> @@ -24,22 +25,25 @@ python.pkgs.buildPythonPackage rec {
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      description = "PyO3 word count example";
>      homepage = "https://github.com/PyO3/pyo3";
> -    license = licenses.asl20;
> +    license = lib.licenses.asl20;
>      maintainers = [ ];

Maybe this, too?

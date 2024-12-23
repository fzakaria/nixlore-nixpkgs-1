From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jenkins-job-builder: 6.4.1 -> 6.4.2
Date: Mon, 23 Dec 2024 02:45:24 +0000
Message-ID: <367285.rc1895178710@nixpkgs.nixlore.dev>
In-Reply-To: <367285.patch.3c1d71c5b880@nixpkgs.nixlore.dev>
References: <367285@nixpkgs.nixlore.dev> <367285.patch.3c1d71c5b880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367285#discussion_r1895178710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jenkins-job-builder/default.nix b/pkgs/development/python-modules/jenkins-job-builder/default.nix
> @@ -18,22 +18,15 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-Re7rNAcm0cpSx1tmSzTjfDlW7y236lzFKFjVw0uUTmw=";
> +    hash = "sha256-G+DVRd6o3GwTdFNnJkotIidrxexJZSdgCGXTA4KnJJA=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.

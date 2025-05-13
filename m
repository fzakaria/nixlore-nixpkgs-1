From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysunspec2: init at 1.2.1
Date: Tue, 13 May 2025 18:26:23 +0000
Message-ID: <399797.rc2087408112@nixpkgs.nixlore.dev>
In-Reply-To: <399797.rc2053870719@nixpkgs.nixlore.dev>
References: <399797@nixpkgs.nixlore.dev> <399797.rc2053870719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399797#discussion_r2087408112
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pysunspec2/package.nix b/pkgs/by-name/py/pysunspec2/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  python3,
> +  fetchPypi,
> +}:
> +
> +python3.pkgs.buildPythonPackage rec {

Thanks for the review:) Fixed it if I understood correctly.

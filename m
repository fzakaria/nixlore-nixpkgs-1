From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jenkinsapi: support new pytest
Date: Tue, 16 Apr 2024 22:38:35 +0000
Message-ID: <304651.rc1568009071@nixpkgs.nixlore.dev>
In-Reply-To: <304651.patch.36964c5df034@nixpkgs.nixlore.dev>
References: <304651@nixpkgs.nixlore.dev> <304651.patch.36964c5df034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304651#discussion_r1568009071
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
> @@ -29,6 +34,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      pytz
>      requests
> +    setuptools

Are `jenkinsapi_tests` used by downstream packages, or could `setuptools` to into `nativeBuildInputs`/`nativeCheckInputs`?

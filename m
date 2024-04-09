From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.arviz: 0.17.1 -> 0.18.0
Date: Tue, 09 Apr 2024 22:19:30 +0000
Message-ID: <301743.rc1558362405@nixpkgs.nixlore.dev>
In-Reply-To: <301743.rc1558338068@nixpkgs.nixlore.dev>
References: <301743@nixpkgs.nixlore.dev> <301743.rc1558338068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301743#discussion_r1558362405
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
> @@ -52,6 +55,7 @@ buildPythonPackage rec {
>      pandas
>      scipy
>      setuptools

Yes. I think that this derivation was written this way is because all dependencies (even `setuptools`) are listed in [requirement.txt](https://github.com/arviz-devs/arviz/blob/v0.18.0/setup.py).

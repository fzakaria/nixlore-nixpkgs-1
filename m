From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Thu, 30 May 2024 15:32:39 +0000
Message-ID: <312985.rc1620963153@nixpkgs.nixlore.dev>
In-Reply-To: <312985.rc1620938917@nixpkgs.nixlore.dev>
References: <312985@nixpkgs.nixlore.dev> <312985.rc1620938917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312985#discussion_r1620963153
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -1,55 +1,64 @@
>  {
>    lib,
>    buildPythonPackage,
> -  fetchPypi,
> -  pytest,
> -  pytest-cov,
> -  pytest-xdist,

> Keras tests are currently broken. I am working on bringing them back in another PR.

Not all features work, because of how old `tensorflow` is on nixpkgs (causing the `mhcflurry` and `trfl` to fail, but this was already the case).
However, the other ~100-ish downstream dependencies seem to still build fine.

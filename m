From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.h5py: mark as broken on x86_64-darwin
Date: Wed, 31 Jul 2024 05:43:16 +0000
Message-ID: <331154.rc1697929631@nixpkgs.nixlore.dev>
In-Reply-To: <331154.rc1697878163@nixpkgs.nixlore.dev>
References: <331154@nixpkgs.nixlore.dev> <331154.rc1697878163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331154#discussion_r1697929631
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
> @@ -100,5 +101,7 @@ buildPythonPackage rec {
>      homepage = "http://www.h5py.org/";
>      license = lib.licenses.bsd3;
>      maintainers = with lib.maintainers; [ doronbehar ];
> +    # ValueError: Not a datatype (not a datatype)

Sure ! Done.

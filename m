From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.pyrdfa3: remove imp, python311Packages.extruct: 0.13.0 -> 0.16.0, python312Packages.mf2py: 1.1.3 -> 2.0.1
Date: Thu, 18 Jan 2024 11:24:46 +0000
Message-ID: <281730.rc1457305971@nixpkgs.nixlore.dev>
In-Reply-To: <281730.patch.906426ec7522@nixpkgs.nixlore.dev>
References: <281730@nixpkgs.nixlore.dev> <281730.patch.906426ec7522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281730#discussion_r1457305971
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrdfa3/default.nix b/pkgs/development/python-modules/pyrdfa3/default.nix
> @@ -1,51 +1,48 @@
> [...]
> -  patches = [
> -    (fetchpatch {
> -      name = "CVE-2022-4396.patch";
> -      url = "https://github.com/RDFLib/pyrdfa3/commit/ffd1d62dd50d5f4190013b39cedcdfbd81f3ce3e.patch";
> -      hash = "sha256-prRrOwylYcEqKLr/8LIpyJ5Yyt+6+HTUqH5sQXU8tqc=";
> -    })
> -  ];
> -

Why remove the CVE patch?

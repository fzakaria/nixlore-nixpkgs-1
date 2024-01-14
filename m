From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpuctypes: init at unstable-2023-11-26
Date: Sun, 14 Jan 2024 11:26:28 +0000
Message-ID: <278187.rc1451711056@nixpkgs.nixlore.dev>
In-Reply-To: <278187.rc1451420173@nixpkgs.nixlore.dev>
References: <278187@nixpkgs.nixlore.dev> <278187.rc1451420173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278187#discussion_r1451711056
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, fetchFromGitHub
> +, rocmPackages
> +, ocl-icd
> +}:
> +buildPythonPackage {
> +  pname = "gpuctypes";
> +  version = "unstable-2023-11-26";
> +

As I said before, please read the document first.
https://github.com/NixOS/nixpkgs/pull/236913#discussion_r1438114588

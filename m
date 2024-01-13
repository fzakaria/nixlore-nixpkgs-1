From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpuctypes: init at unstable-2023-11-26
Date: Sat, 13 Jan 2024 09:45:33 +0000
Message-ID: <278187.rc1451420173@nixpkgs.nixlore.dev>
In-Reply-To: <278187.patch.17fd05594af9@nixpkgs.nixlore.dev>
References: <278187@nixpkgs.nixlore.dev> <278187.patch.17fd05594af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278187#discussion_r1451420173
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

Please add `pyproject = true` to avoid legacy build.

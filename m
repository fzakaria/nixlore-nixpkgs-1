From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Tue, 29 Apr 2025 07:27:45 +0000
Message-ID: <388735.rc2065692636@nixpkgs.nixlore.dev>
In-Reply-To: <388735.rc2063127186@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.rc2063127186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2065692636
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trl/default.nix b/pkgs/development/python-modules/trl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  datasets,
> +  rich,
> +  transformers,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "trl";
> +  version = "0.15.2";

Indeed, however [Unsloth requirements are not compatible yet](https://github.com/unslothai/unsloth/blob/06349a5d008e16ddc485205d4c8d7cb2b23a58a1/pyproject.toml#L51).

Bumping this requirement may require work upstream.

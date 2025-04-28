From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Mon, 28 Apr 2025 08:07:54 +0000
Message-ID: <388735.rc2063127186@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.b457279ba3e7@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.b457279ba3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2063127186
X-GitHub-Login: GaetanLepage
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

0.17.0 is out.

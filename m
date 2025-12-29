From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Mon, 29 Dec 2025 22:30:03 +0000
Message-ID: <415364.rc2651878790@nixpkgs.nixlore.dev>
In-Reply-To: <415364.patch.7e9b9e21eb85@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.patch.7e9b9e21eb85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2651878790
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pennylane/default.nix b/pkgs/development/python-modules/pennylane/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pennylane";
> +  version = "0.43.2";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.10";

Also not required. (Apologies for being redundant.)

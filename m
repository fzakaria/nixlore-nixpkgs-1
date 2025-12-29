From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Mon, 29 Dec 2025 22:28:48 +0000
Message-ID: <415364.rc2651877503@nixpkgs.nixlore.dev>
In-Reply-To: <415364.r3616844366@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.r3616844366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2651877503
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pennylane-catalyst/default.nix b/pkgs/development/python-modules/pennylane-catalyst/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pennylane-catalyst";
> +  version = "0.13.0";
> +  format = "wheel";
> +
> +  src =
> +    fetchurl

Use `fetchFromGitHub` and build from source. Ask for help if you need it, we're all happy to help.

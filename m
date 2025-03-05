From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.nutpie: 0.13.4 -> 0.14.2
Date: Wed, 05 Mar 2025 23:09:20 +0000
Message-ID: <387320.rc1982314593@nixpkgs.nixlore.dev>
In-Reply-To: <387320.rc1982254901@nixpkgs.nixlore.dev>
References: <387320@nixpkgs.nixlore.dev> <387320.rc1982254901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387320#discussion_r1982314593
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paramax/default.nix b/pkgs/development/python-modules/paramax/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "paramax";
> +  version = "0.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "danielward27";
> +    repo = "paramax";
> +    rev = "v${version}";

Oops, fixed. Also in `flowjax`.

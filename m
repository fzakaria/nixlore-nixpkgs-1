From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 13:54:09 +0000
Message-ID: <386013.rc1976424650@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.dd87a30c58b9@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.dd87a30c58b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976424650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "glitchtip";
> +    repo = "glitchtip-backend";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-OTf2rvx+ONnB7pLB7rinztXL7l2eZfIuI7PosCXaOH8=";
> +  };
> +
> +  propagatedBuildInputs = pythonPackages;

We want to use use dependencies and build-system here, too

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.flax: 0.9.0 -> 0.10.1
Date: Tue, 05 Nov 2024 22:17:28 +0000
Message-ID: <353862.rc1830072713@nixpkgs.nixlore.dev>
In-Reply-To: <353862.rc1829611001@nixpkgs.nixlore.dev>
References: <353862@nixpkgs.nixlore.dev> <353862.rc1829611001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353862#discussion_r1830072713
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "flaxlib";
> +  version = "0.0.1a1";
> +  pyproject = true;
> +
> +  inherit (flax) src;

I would prefer to merge this update as is. I don't have the time currently to look at this.
I will do the updates manually for now.

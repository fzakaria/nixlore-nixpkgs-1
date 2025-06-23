From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.fireworks-ai: 0.15.13 -> 0.17.16
Date: Mon, 23 Jun 2025 21:43:07 +0000
Message-ID: <416762.rc2162579255@nixpkgs.nixlore.dev>
In-Reply-To: <416762.rc2162446316@nixpkgs.nixlore.dev>
References: <416762@nixpkgs.nixlore.dev> <416762.rc2162446316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416762#discussion_r2162579255
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncstdlib-fw/default.nix b/pkgs/development/python-modules/asyncstdlib-fw/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "3.13.2";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    pname = "asyncstdlib_fw";
> +    inherit version;
> +    hash = "sha256-Ua0JTCBMWTbDBA84wy/W1UmzkcmA8h8foJW2X7aAah8=";
> +  };

Try now. I dropped the whole PR into draft while I was checking everything and running nixpkgs-review. Trying to minimize the number of iterations for you.

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pandoc-mustache: init at 0.1.0
Date: Sat, 15 Feb 2025 00:55:26 +0000
Message-ID: <382100.rc1956961341@nixpkgs.nixlore.dev>
In-Reply-To: <382100.patch.489769f7c4d7@nixpkgs.nixlore.dev>
References: <382100@nixpkgs.nixlore.dev> <382100.patch.489769f7c4d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382100#discussion_r1956961341
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandoc-mustache/package.nix b/pkgs/by-name/pa/pandoc-mustache/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "pandoc-mustache";
> +  version = "0.1.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-xGjRwhZ2zx+YJARaB4/l1OhFauy/LMosIjMQqoGnxrM=";
> +  };

new packages are preferred to use fetchFromGitHub

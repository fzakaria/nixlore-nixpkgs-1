From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch-bench: init at unstable-2024-07-18
Date: Fri, 01 Nov 2024 15:52:34 +0000
Message-ID: <352827.rc1825983739@nixpkgs.nixlore.dev>
In-Reply-To: <352827.rc1825885316@nixpkgs.nixlore.dev>
References: <352827@nixpkgs.nixlore.dev> <352827.rc1825885316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352827#discussion_r1825983739
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchprofile/default.nix b/pkgs/development/python-modules/torchprofile/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "torchprofile";
> +  version = "0.0.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "zhijian-liu";
> +    repo = "torchprofile";
> +    rev = "v${version}";

Ah thank you, I always forgot that one.

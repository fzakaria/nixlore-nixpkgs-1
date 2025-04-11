From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add onelogin and onelogin-aws-assume-role python libraries
Date: Fri, 11 Apr 2025 14:49:06 +0000
Message-ID: <397946.rc2039703281@nixpkgs.nixlore.dev>
In-Reply-To: <397946.patch.3bf5af19d8f7@nixpkgs.nixlore.dev>
References: <397946@nixpkgs.nixlore.dev> <397946.patch.3bf5af19d8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397946#discussion_r2039703281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onelogin/2.nix b/pkgs/development/python-modules/onelogin/2.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "onelogin";
> +    repo = "onelogin-python-sdk";
> +    rev = version;
> +    hash = "sha256-KfrYvsNr+RZOTmhJHYcLhxvKy00vUmejvcX9d1e6Rqo=";
> +  };
> +
> +  sourceRoot = "${src.name}";

Isn't this the default? Did you get an error and set this?

From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mkdocs-awesome-nav: 2.10.1 -> 3.0.0
Date: Thu, 20 Mar 2025 11:33:22 +0000
Message-ID: <389086.rc2005408274@nixpkgs.nixlore.dev>
In-Reply-To: <389086.rc1995305970@nixpkgs.nixlore.dev>
References: <389086@nixpkgs.nixlore.dev> <389086.rc1995305970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389086#discussion_r2005408274
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  nativeBuildInputs = [ flit-core ];
> +
> +  nativeCheckInputs = [
> +    git
> +    pytestCheckHook
> +    mkdocs-exclude
> +    mkdocs-material

See above.

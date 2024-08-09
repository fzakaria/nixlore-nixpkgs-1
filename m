From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cxxheaderparser: init at 1.3.3
Date: Fri, 09 Aug 2024 18:07:47 +0000
Message-ID: <333499.rc1711932166@nixpkgs.nixlore.dev>
In-Reply-To: <333499.patch.c69834549099@nixpkgs.nixlore.dev>
References: <333499@nixpkgs.nixlore.dev> <333499.patch.c69834549099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333499#discussion_r1711932166
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cxxheaderparser/default.nix b/pkgs/development/python-modules/cxxheaderparser/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postPatch = ''
> +    # version.py is generated based on latest git tag
> +    echo "__version__ = '${version}'" > cxxheaderparser/version.py
> +  '';
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel

```suggestion
```

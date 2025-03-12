From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyoxigraph: init at 0.4.5
Date: Wed, 12 Mar 2025 22:25:48 +0000
Message-ID: <368568.rc1992379798@nixpkgs.nixlore.dev>
In-Reply-To: <368568.patch.0ff0d67f47aa@nixpkgs.nixlore.dev>
References: <368568@nixpkgs.nixlore.dev> <368568.patch.0ff0d67f47aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368568#discussion_r1992379798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyoxigraph/default.nix b/pkgs/development/python-modules/pyoxigraph/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    tag = "v${version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-yMXNt7pGiwYDXjmHxKUQpqNrAmnFpg21Vc5R1DmwsHc=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit src;
> +    name = "${pname}-${version}";

```suggestion
    inherit pname version src;
```

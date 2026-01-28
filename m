From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Camshark
Date: Wed, 28 Jan 2026 16:48:51 +0000
Message-ID: <408455.rc2737562278@nixpkgs.nixlore.dev>
In-Reply-To: <408455.patch.af63b0c66222@nixpkgs.nixlore.dev>
References: <408455@nixpkgs.nixlore.dev> <408455.patch.af63b0c66222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408455#discussion_r2737562278
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pidng/default.nix b/pkgs/development/python-modules/pidng/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "PiDNG";
> +    rev = "e2f5a8da509c46ea8f85117e2a4ee27ccb60a7ce";
> +    sha256 = "sha256-+VXC382k5hVEWkSRyiYUbmupZoBCkQmUd8NH3sxXaIo=";
> +  };
> +
> +  format = "setuptools";
> +
> +  propagatedBuildInputs = [ numpy ];

```suggestion
  pyproject = false;

  build-system = [ setuptools ];
```

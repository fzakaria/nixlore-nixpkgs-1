From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyfetch: init at 0.2
Date: Sun, 10 Nov 2024 12:14:52 +0000
Message-ID: <354927.rc1835677839@nixpkgs.nixlore.dev>
In-Reply-To: <354927.patch.cbab3526ee38@nixpkgs.nixlore.dev>
References: <354927@nixpkgs.nixlore.dev> <354927.patch.cbab3526ee38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354927#discussion_r1835677839
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyfetch/package.nix b/pkgs/by-name/ti/tinyfetch/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "abrik1";
> +    repo = "tinyfetch";
> +    rev = "c23c22d8af6cf60f15e18c9859623e2faff03dbc";
> +    hash = "sha256-nuC7Xtfg7rf6/IDhUKT2JZD9V0Hl/welNAFDJYJKwmA=";
> +  };
> +
> +  buildInputs = [ gcc ];

```suggestion
```

Does it still build?

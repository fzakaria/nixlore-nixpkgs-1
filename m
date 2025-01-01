From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pygerber: init at 2.4.2, pytest-lsp: init at 0.4.3
Date: Wed, 01 Jan 2025 11:54:10 +0000
Message-ID: <359437.rc1900382533@nixpkgs.nixlore.dev>
In-Reply-To: <359437.patch.a7229e079357@nixpkgs.nixlore.dev>
References: <359437@nixpkgs.nixlore.dev> <359437.patch.a7229e079357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359437#discussion_r1900382533
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygerber/default.nix b/pkgs/development/python-modules/pygerber/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      owner = "python-pillow";
> +      repo = "pillow";
> +      rev = "refs/tags/10.4.0";
> +      hash = "sha256-Q3yvFyJf4gFaVY9X4PlgCE2rU1l9NEXkHBaNZfoHhvU=";
> +    };
> +  });
> +
> +in

```suggestion
```
Upstream supports newer Pillow versions https://github.com/Argmaster/pygerber/blob/9c2eeb4099822a9ef9a00938e43fef9d65dc638b/pyproject.toml#L58-L61

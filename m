From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Wed, 17 Jul 2024 01:12:56 +0000
Message-ID: <327446.rc1680232600@nixpkgs.nixlore.dev>
In-Reply-To: <327446.patch.fbfa8e21e6e5@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev> <327446.patch.fbfa8e21e6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1680232600
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/guidata/default.nix b/pkgs/development/python-modules/guidata/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "PlotPyStack";
> +    repo = "guidata";
> +    rev = "v${version}";
> +    hash = "sha256-zxP92BrUNmX4GjsNRuRO7UH29/HPHShSKniTYIqP148=";
> +  };

```suggestion
  };
  
  build-system = [ setuptools ];
```

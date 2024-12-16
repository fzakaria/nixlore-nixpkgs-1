From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.falconpy: init at v1.4.6
Date: Mon, 16 Dec 2024 06:46:59 +0000
Message-ID: <365455.rc1886261673@nixpkgs.nixlore.dev>
In-Reply-To: <365455.patch.b7fb92bff767@nixpkgs.nixlore.dev>
References: <365455@nixpkgs.nixlore.dev> <365455.patch.b7fb92bff767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365455#discussion_r1886261673
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/falconpy/default.nix b/pkgs/development/python-modules/falconpy/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    hatchling
> +    requests
> +  ];

```suggestion
  build-system = [ hatchling ];

  dependencies = [
    requests
  ];
```

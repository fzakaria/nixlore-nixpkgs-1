From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.python-homeassistant-analytics: init at 0.6.0
Date: Mon, 22 Apr 2024 18:31:08 +0000
Message-ID: <305896.rc1575202597@nixpkgs.nixlore.dev>
In-Reply-To: <305896.patch.5a1d3940b801@nixpkgs.nixlore.dev>
References: <305896@nixpkgs.nixlore.dev> <305896.patch.5a1d3940b801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305896#discussion_r1575202597
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-homeassistant-analytics/default.nix b/pkgs/development/python-modules/python-homeassistant-analytics/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    repo = "python-homeassistant-analytics";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-uGi72UCIIvb5XZl7RkiAiR/TS+5VCpyvZfBsmlPzQEs=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "--cov" ""

```suggestion
      --replace-fail "--cov" ""
```

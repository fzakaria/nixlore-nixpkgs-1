From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] weblate: 5.8.3 -> 5.9.2 and fix
Date: Mon, 30 Dec 2024 14:14:06 +0000
Message-ID: <369307.rc1899571583@nixpkgs.nixlore.dev>
In-Reply-To: <369307.patch.49f727175c13@nixpkgs.nixlore.dev>
References: <369307@nixpkgs.nixlore.dev> <369307.patch.49f727175c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369307#discussion_r1899571583
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crochet/default.nix b/pkgs/development/python-modules/crochet/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  dependencies = [
> +    twisted
> +    wrapt
> +  ];
> +
> +  pythonImportsCheck = [ "crochet" ];
> +

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```

I noticed crochet has pytest tests.

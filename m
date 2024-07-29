From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Mon, 29 Jul 2024 17:00:22 +0000
Message-ID: <329403.rc1695565231@nixpkgs.nixlore.dev>
In-Reply-To: <329403.patch.8a10b16cfa1c@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.patch.8a10b16cfa1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1695565231
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outdated/default.nix b/pkgs/development/python-modules/outdated/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [ setuptools-scm ];
> +
> +  dependencies = [
> +    littleutils
> +    requests
> +  ];
> +

`outdated` also have tests but with `unittest` library (https://github.com/alexmojaki/outdated/blob/master/tests.py)

```suggestion
  nativeCheckInputs = [
    unittestCheckHook
  ];
```

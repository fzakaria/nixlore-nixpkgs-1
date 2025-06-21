From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.djoser: init at 2.3.1
Date: Sat, 21 Jun 2025 09:02:04 +0000
Message-ID: <418489.rc2159983595@nixpkgs.nixlore.dev>
In-Reply-To: <418489.rc2159862452@nixpkgs.nixlore.dev>
References: <418489@nixpkgs.nixlore.dev> <418489.rc2159862452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418489#discussion_r2159983595
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djoser/default.nix b/pkgs/development/python-modules/djoser/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  pyproject = true;
> +
> +  build-system = [
> +    poetry-core
> +  ];
> +

Looks like you can't just `disabledTestPaths`. Maybe leave it here.

```suggestion

  # djet isn't packaged yet
  # nativeCheckInputs = [ pytestCheckHook ];

```

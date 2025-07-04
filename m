From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.srctools: init at 2.6.0
Date: Fri, 04 Jul 2025 16:35:41 +0000
Message-ID: <422236.rc2185755613@nixpkgs.nixlore.dev>
In-Reply-To: <422236.patch.eff700051b6b@nixpkgs.nixlore.dev>
References: <422236@nixpkgs.nixlore.dev> <422236.patch.eff700051b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422236#discussion_r2185755613
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srctools/default.nix b/pkgs/development/python-modules/srctools/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    cython_3_1
> +  ];
> +
> +  dependencies = [
> +    attrs
> +    useful-types
> +  ];
> +

```suggestion

  nativeCheckInputs = [ pytestCheckHook ];

```

May need to switch to GitHub source.

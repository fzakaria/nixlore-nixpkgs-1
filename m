From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dragonmapper: init at 0.2.7
Date: Sun, 16 Feb 2025 22:00:00 +0000
Message-ID: <335514.rc1957424165@nixpkgs.nixlore.dev>
In-Reply-To: <335514.patch.e84e2dc4ab8e@nixpkgs.nixlore.dev>
References: <335514@nixpkgs.nixlore.dev> <335514.patch.e84e2dc4ab8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335514#discussion_r1957424165
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dragonmapper/default.nix b/pkgs/development/python-modules/dragonmapper/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hanzidentifier
> +    zhon
> +  ];
> +
> +  nativeCheckInputs = [ unittestCheckHook ];
> +
> +  pythonImportsCheck = [ "dragonmapper" ];
> +

```suggestion
passthru.updateScript = nix-update-script { };
```

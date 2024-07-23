From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mdformat-gfm-alerts: init at 1.0.1
Date: Tue, 23 Jul 2024 20:35:23 +0000
Message-ID: <328747.rc1688684636@nixpkgs.nixlore.dev>
In-Reply-To: <328747.patch.1bca03dfe35b@nixpkgs.nixlore.dev>
References: <328747@nixpkgs.nixlore.dev> <328747.patch.1bca03dfe35b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328747#discussion_r1688684636
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix b/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mdit-py-plugins
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  disabledTests = [
> +  ];
> +

Can be removed.

```suggestion
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.patchpy: init at 2.0.4
Date: Fri, 26 Jul 2024 17:25:39 +0000
Message-ID: <317377.rc1693380881@nixpkgs.nixlore.dev>
In-Reply-To: <317377.patch.0c3b0a27b911@nixpkgs.nixlore.dev>
References: <317377@nixpkgs.nixlore.dev> <317377.patch.0c3b0a27b911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317377#discussion_r1693380881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patchpy/default.nix b/pkgs/development/python-modules/patchpy/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dependencies = [ more-itertools pretalx ];
> +
> +  pythonImportsCheck = [ "patchpy" ];
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "A modern Python library for patch file parsing (diff file parsing)";

```suggestion
    description = "Modern Python library for patch file parsing";
```

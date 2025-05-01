From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dspy: init at 3.0.0b2
Date: Thu, 01 May 2025 16:41:38 +0000
Message-ID: <403166.rc2070495020@nixpkgs.nixlore.dev>
In-Reply-To: <403166.patch.e5fb644a7a2c@nixpkgs.nixlore.dev>
References: <403166@nixpkgs.nixlore.dev> <403166.patch.e5fb644a7a2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403166#discussion_r2070495020
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magicattr/default.nix b/pkgs/development/python-modules/magicattr/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "magicattr"
> +  ];
> +
> +  meta = {
> +    description = "Getattr and setattr that works on nested objects, lists, dicts, and any combination thereof without resorting to eval";
> +    homepage = "https://github.com/frmdstryr/magicattr";

```suggestion
    homepage = "https://github.com/frmdstryr/magicattr";
    changelog = "https://github.com/frmdstryr/magicattr/releases/tag/v${version}";
```

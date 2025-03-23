From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyopenjtalk: init at 0.4.1
Date: Sun, 23 Mar 2025 01:57:24 +0000
Message-ID: <391690.rc2008990942@nixpkgs.nixlore.dev>
In-Reply-To: <391690.patch.0bb98f2d7367@nixpkgs.nixlore.dev>
References: <391690@nixpkgs.nixlore.dev> <391690.patch.0bb98f2d7367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391690#discussion_r2008990942
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopenjtalk/default.nix b/pkgs/development/python-modules/pyopenjtalk/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "pyopenjtalk"
> +  ];
> +
> +  meta = {
> +    description = "Python wrapper for OpenJTalk";
> +    homepage = "https://github.com/r9y9/pyopenjtalk";

```suggestion
    homepage = "https://github.com/r9y9/pyopenjtalk";
    changelog = "https://github.com/r9y9/pyopenjtalk/releases/tag/v${version}";
```

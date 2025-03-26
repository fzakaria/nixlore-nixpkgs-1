From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.svcs: init at 25.1.0
Date: Wed, 26 Mar 2025 21:25:54 +0000
Message-ID: <393328.rc2015020608@nixpkgs.nixlore.dev>
In-Reply-To: <393328.patch.9a704957c4eb@nixpkgs.nixlore.dev>
References: <393328@nixpkgs.nixlore.dev> <393328.patch.9a704957c4eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393328#discussion_r2015020608
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svcs/default.nix b/pkgs/development/python-modules/svcs/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    httpx
> +  ];
> +
> +  pythonImportsCheck = [ "svcs" ];
> +
> +  meta = {
> +    description = "A Flexible Service Locator for Python";
> +    homepage = "https://github.com/hynek/svcs";

```suggestion
    homepage = "https://github.com/hynek/svcs";
    changelog = "https://github.com/hynek/svcs/releases/tag/${version}";
```

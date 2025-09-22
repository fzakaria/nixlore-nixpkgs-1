From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.saiph: init at 2.0.3
Date: Mon, 22 Sep 2025 14:01:28 +0000
Message-ID: <352710.rc2368570546@nixpkgs.nixlore.dev>
In-Reply-To: <352710.patch.774303d82777@nixpkgs.nixlore.dev>
References: <352710@nixpkgs.nixlore.dev> <352710.patch.774303d82777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352710#discussion_r2368570546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/saiph/default.nix b/pkgs/development/python-modules/saiph/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "saiph"
> +  ];
> +
> +  meta = {
> +    description = "A projection package";
> +    homepage = "https://github.com/octopize/saiph/tree/main";

```suggestion
    homepage = "https://github.com/octopize/saiph";
```

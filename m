From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plyara: init at 2.1.1
Date: Sat, 07 Dec 2024 22:02:02 +0000
Message-ID: <362909.rc1874570754@nixpkgs.nixlore.dev>
In-Reply-To: <362909.patch.205a24071cff@nixpkgs.nixlore.dev>
References: <362909@nixpkgs.nixlore.dev> <362909.patch.205a24071cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362909#discussion_r1874570754
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyara/default.nix b/pkgs/development/python-modules/plyara/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "plyara"
> +  ];
> +
> +  meta = {
> +    description = "Parse YARA rules";
> +    homepage = "https://pypi.org/project/plyara/";

```suggestion
    homepage = "https://pypi.org/project/plyara/";
    changelog = "https://github.com/plyara/plyara/releases/tag/v${version}";
```

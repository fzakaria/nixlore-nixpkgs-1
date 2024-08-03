From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jianpu-ly: init at 1.801
Date: Sat, 03 Aug 2024 01:19:51 +0000
Message-ID: <328894.rc1702426261@nixpkgs.nixlore.dev>
In-Reply-To: <328894.patch.ff0cde38b126@nixpkgs.nixlore.dev>
References: <328894@nixpkgs.nixlore.dev> <328894.patch.ff0cde38b126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328894#discussion_r1702426261
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jianpu-ly/default.nix b/pkgs/development/python-modules/jianpu-ly/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  pythonImportsCheck = [ "jianpu_ly" ];
> +  # no tests in shipped with upstream
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://ssb22.user.srcf.net/mwrhome/jianpu-ly.html";
> +    description = "jianpu-ly is a Python program that assists with printing jianpu";

*`meta.description` must: [...] Not start with the package name. *
> https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

```suggestion
    description = "Assists with printing jianpu";
```

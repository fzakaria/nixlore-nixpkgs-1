From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.mkdocs-autolinks-plugin: init at 0.7.1
Date: Wed, 20 Mar 2024 17:01:39 +0000
Message-ID: <297453.rc1532475072@nixpkgs.nixlore.dev>
In-Reply-To: <297453.patch.c0c089e8c615@nixpkgs.nixlore.dev>
References: <297453@nixpkgs.nixlore.dev> <297453.patch.c0c089e8c615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297453#discussion_r1532475072
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix b/pkgs/development/python-modules/mkdocs-autolinks-plugin/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pythonImportsCheck = [ "mkdocs_autolinks_plugin" ];
> +
> +  meta = with lib; {
> +    description = "An MkDocs plugin that simplifies relative linking between documents";
> +    homepage = "https://github.com/zachhannum/mkdocs-autolinks-plugin";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lucas-deangelis ];
> +    platforms = lib.platforms.linux;

No needed as it's the module seems to be pure Python.

```suggestion
```

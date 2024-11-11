From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytmx: 3.31 -> 3.32
Date: Mon, 11 Nov 2024 22:31:17 +0000
Message-ID: <288668.rc1837272425@nixpkgs.nixlore.dev>
In-Reply-To: <288668.patch.df001468e892@nixpkgs.nixlore.dev>
References: <288668@nixpkgs.nixlore.dev> <288668.patch.df001468e892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288668#discussion_r1837272425
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
> @@ -7,22 +7,30 @@
> [...]
> +    hash = "sha256-zRrMk812gAZoCAeYq4Uz/1RwJ0lJc7szyZ3IQDYZOd4=";
>    };
>  
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
>    propagatedBuildInputs = [

```suggestion
  build-system = [
    setuptools-scm
  ];

  dependencies = [
```

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Fri, 08 Aug 2025 18:58:45 +0000
Message-ID: <425530.rc2263794454@nixpkgs.nixlore.dev>
In-Reply-To: <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2263794454
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250808185845.V8H83LpwGayPuJvEnH2Mriq_nxrzdpO15Zz03Z8NmY0@z>

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  pythonImportsCheck = [ "dearpygui" ];
> +
> +  meta = {
> +    description = "Fast and powerful Graphical User Interface Toolkit for Python with minimal dependencies";

```suggestion
    description = "Graphical User Interface Toolkit for Python";
```
Avoid subjective language.

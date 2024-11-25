From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.qtile-bonsai: init at 0.4.0
Date: Mon, 25 Nov 2024 20:45:26 +0000
Message-ID: <356700.rc1857323803@nixpkgs.nixlore.dev>
In-Reply-To: <356700.patch.b8fe6def7873@nixpkgs.nixlore.dev>
References: <356700@nixpkgs.nixlore.dev> <356700.patch.b8fe6def7873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356700#discussion_r1857323803
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-bonsai/default.nix b/pkgs/development/python-modules/qtile-bonsai/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  pythonImportCheck = [ "qtile-bonsai" ];
> +
> +  meta = {
> +    changelog = "https://github.com/aravinda0/qtile-bonsai/releases/tag/${version}";
> +    homepage = "https://github.com/aravinda0/qtile-bonsai";
> +    description = "Qtile Bonsai provides a flexible layout for the qtile tiling window manager";

```suggestion
    description = "Flexible layout for the qtile tiling window manager";
```
description should not repeat package name

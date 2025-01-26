From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.connected-components-3d: init at 3.22.0
Date: Sun, 26 Jan 2025 14:23:37 +0000
Message-ID: <376480.rc1929787719@nixpkgs.nixlore.dev>
In-Reply-To: <376480.patch.c003c7dfcca5@nixpkgs.nixlore.dev>
References: <376480@nixpkgs.nixlore.dev> <376480.patch.c003c7dfcca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376480#discussion_r1929787719
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/connected-components-3d/default.nix b/pkgs/development/python-modules/connected-components-3d/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Connected components on discrete and continuous multilabel 3D & 2D images";
> +    homepage = "https://github.com/seung-lab/connected-components-3d";
> +    changelog = "https://github.com/seung-lab/connected-components-3d/releases/tag/${version}";
> +    license = licenses.lgpl3Plus;
> +    maintainers = with maintainers; [ bcdarwin ];
> +  };

```suggestion
  meta = {
    description = "Connected components on discrete and continuous multilabel 3D & 2D images";
    homepage = "https://github.com/seung-lab/connected-components-3d";
    changelog = "https://github.com/seung-lab/connected-components-3d/releases/tag/${version}";
    license = lib.licenses.lgpl3Plus;
    maintainers = with lib.maintainers; [ bcdarwin ];
  };
```

From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kalgebra: init at 23.08.3
Date: Mon, 04 Dec 2023 20:48:44 +0000
Message-ID: <271424.rc1414476725@nixpkgs.nixlore.dev>
In-Reply-To: <271424.patch.44d6d9ff6a2d@nixpkgs.nixlore.dev>
References: <271424@nixpkgs.nixlore.dev> <271424.patch.44d6d9ff6a2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271424#discussion_r1414476725
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kalgebra.nix b/pkgs/applications/kde/kalgebra.nix
> @@ -0,0 +1,46 @@
> [...]
> +    qtwebengine
> +    plasma-framework
> +  ];
> +
> +  meta = {
> +    homepage = "https://apps.kde.org/kalgebra/";
> +    description = "A 2D and 3D Graph Calculator";
> +    license = with lib.licenses; [ gpl2 ];

```suggestion
    license = with lib.licenses; [ gpl2Plus ];
```

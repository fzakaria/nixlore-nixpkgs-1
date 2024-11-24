From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.linuxpy: init at 0.20.0
Date: Sun, 24 Nov 2024 15:40:29 +0000
Message-ID: <353823.rc1855478023@nixpkgs.nixlore.dev>
In-Reply-To: <353823.patch.8fb22f131508@nixpkgs.nixlore.dev>
References: <353823@nixpkgs.nixlore.dev> <353823.patch.8fb22f131508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353823#discussion_r1855478023
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linuxpy/default.nix b/pkgs/development/python-modules/linuxpy/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    setuptools
> +  ];
> +
> +  meta = with lib; {
> +    description = "Human friendly interface to linux subsystems using python";
> +    homepage = "https://github.com/tiagocoutinho/linuxpy";
> +    license = licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ kekschen ];

```suggestion
    maintainers = with lib.maintainers; [ kekschen ];
    platforms = lib.platforms.linux;
```
I would guess it is not very useful elsewhere.

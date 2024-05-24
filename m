From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfreeze: init at 0-unstable-2024-05-23
Date: Fri, 24 May 2024 01:32:17 +0000
Message-ID: <314114.rc1612563086@nixpkgs.nixlore.dev>
In-Reply-To: <314114.patch.b49599be7220@nixpkgs.nixlore.dev>
References: <314114@nixpkgs.nixlore.dev> <314114.patch.b49599be7220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314114#discussion_r1612563086
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayfreeze/package.nix b/pkgs/by-name/wa/wayfreeze/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    libxkbcommon
> +  ];
> +
> +  meta = with lib; {
> +    description = "A tool to freeze the screen of a Wayland compositor";
> +    homepage = "https://github.com/Jappie3/wayfreeze";
> +    license = licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ purrpurrn ];

```suggestion
    maintainers = with lib.maintainers; [ purrpurrn ];
    mainProgram = "wayfreeze";
    platforms = platforms.linux;
```

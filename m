From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alisthelper: init at 0.2.0-unstable-2025-01-04
Date: Sat, 05 Apr 2025 21:20:31 +0000
Message-ID: <396137.rc2029972976@nixpkgs.nixlore.dev>
In-Reply-To: <396137.patch.10b458f3464d@nixpkgs.nixlore.dev>
References: <396137@nixpkgs.nixlore.dev> <396137.patch.10b458f3464d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396137#discussion_r2029972976
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alisthelper/package.nix b/pkgs/by-name/al/alisthelper/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      exec = "alisthelper";
> +      icon = "alisthelper";
> +      desktopName = "Alist Helper";
> +    })
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 assets/alisthelper.png $out/share/pixmaps/alisthelper.png

```suggestion
    install -Dm644 assets/alisthelper.png -t $out/share/pixmaps
```

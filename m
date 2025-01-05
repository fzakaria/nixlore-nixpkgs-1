From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] finalcut: init at 0.9.1
Date: Sun, 05 Jan 2025 14:49:30 +0000
Message-ID: <371143.rc1903286312@nixpkgs.nixlore.dev>
In-Reply-To: <371143.patch.072cf6784aef@nixpkgs.nixlore.dev>
References: <371143@nixpkgs.nixlore.dev> <371143.patch.072cf6784aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371143#discussion_r1903286312
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalcut/package.nix b/pkgs/by-name/fi/finalcut/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  buildInputs = [ ncurses ];
> +
> +  meta = {
> +    description = "A text-based widget toolkit";
> +    homepage = "https://github.com/gansm/finalcut";
> +    license = lib.licenses.lgpl3Plus;

```suggestion
    license = lib.licenses.lgpl3Only;
```

maybe finalcut is granted the LGPLv3 only license. [ref](https://github.com/gansm/finalcut#license)

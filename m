From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q5go: init at 2.1.3
Date: Mon, 01 Apr 2024 15:26:36 +0000
Message-ID: <300324.rc1546447967@nixpkgs.nixlore.dev>
In-Reply-To: <300324.patch.ebace4b0e076@nixpkgs.nixlore.dev>
References: <300324@nixpkgs.nixlore.dev> <300324.patch.ebace4b0e076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300324#discussion_r1546447967
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q5/q5go/package.nix b/pkgs/by-name/q5/q5go/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +  buildInputs = with libsForQt5.qt5; [
> +    qtbase
> +    qtsvg
> +    qtmultimedia
> +  ];
> +  nativeBuildInputs = [
> +    libsForQt5.qt5.wrapQtAppsHook

```suggestion
    libsForQt5.wrapQtAppsHook
```

From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Fri, 15 Nov 2024 15:48:02 +0000
Message-ID: <349714.rc1844085810@nixpkgs.nixlore.dev>
In-Reply-To: <349714.patch.250ac961c138@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev> <349714.patch.250ac961c138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#discussion_r1844085810
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
> @@ -1,25 +1,58 @@
> [...]
> +    qt6.qtbase
> +    qt6.qtsvg
> +  ];
> +
> +  # Correction : buildSystem -> nativeBuildInputs
> +  nativeBuildInputs = with pythonPackages; [
> +    setuptools
> +    qt6.wrapQtAppsHook # Déplacé ici car c'est un outil de build

English please, the comment is unnecessary.

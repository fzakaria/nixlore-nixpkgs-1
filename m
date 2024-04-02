From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kshutdown: init at 5.91-beta
Date: Tue, 02 Apr 2024 10:45:28 +0000
Message-ID: <298729.rc1547606631@nixpkgs.nixlore.dev>
In-Reply-To: <298729.patch.fe78a1b27bb5@nixpkgs.nixlore.dev>
References: <298729@nixpkgs.nixlore.dev> <298729.patch.fe78a1b27bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298729#discussion_r1547606631
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/kshutdown/package.nix b/pkgs/by-name/ks/kshutdown/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    url = "https://downloads.sourceforge.net/project/kshutdown/KShutdown/${finalAttrs.version}/kshutdown-source-${finalAttrs.version}.zip";
> +    hash = "sha256-gWXpVBhoZ57kaQV1C+xCBYc2gZjzJfFViD/SI9D+BRc=";
> +    name = "kshutdown-source-${finalAttrs.version}.zip";
> +  };
> +
> +
> +  nativeBuildInputs = [ extra-cmake-modules unzip libsForQt5.wrapQtAppsHook ];
> +  buildInputs = with libsForQt5; [ qtbase kxmlgui knotifyconfig kidletime ];

add a blank line between these two

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pollymc-unwrapped: init at 8.0
Date: Tue, 09 Jul 2024 03:33:16 +0000
Message-ID: <325495.rc1669626820@nixpkgs.nixlore.dev>
In-Reply-To: <325495@nixpkgs.nixlore.dev>
References: <325495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325495#discussion_r1669626820
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +      # we wrap our binary manually
> +      (lib.cmakeFeature "INSTALL_BUNDLE" "nodeps")
> +      # disable built-in updater
> +      (lib.cmakeFeature "MACOSX_SPARKLE_UPDATE_FEED_URL" "''")
> +      (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/Applications/")
> +    ];
> +
> +  dontWrapQtApps = true;

(So why we don't wrap it?)

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 18:35:49 +0000
Message-ID: <286522.rc1478718985@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478602949@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478602949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478718985
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/default.nix b/pkgs/kde/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +        zxing-cpp
> +        ;
> +
> +      # Alias to match metadata
> +      kquickimageeditor = self.kquickimageedit;
> +
> +      # Alias because it's just data
> +      plasma-wayland-protocols = libsForQt5.plasma-wayland-protocols;

Not really, because it is still technically built with Qt5 (via ECM etc).

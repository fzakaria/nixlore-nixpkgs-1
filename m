From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qqsp: init at 1.9, qsp: init at 0-unstable-2024-11-27
Date: Sun, 26 Jan 2025 17:13:15 +0000
Message-ID: <363124.rc1929823358@nixpkgs.nixlore.dev>
In-Reply-To: <363124.rc1895613443@nixpkgs.nixlore.dev>
References: <363124@nixpkgs.nixlore.dev> <363124.rc1895613443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363124#discussion_r1929823358
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqsp/package.nix b/pkgs/by-name/qq/qqsp/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    qt5.qtwebengine
> +    qt5.qtbase
> +  ];
> +  nativeBuildInputs = [
> +    qt5.qmake
> +    qt5.qtbase
> +    qt5.qtmultimedia
> +    qt5.qtwebengine

Indeed, Qt + strictDeps is a mess at the moment. You can leave it as is I think.

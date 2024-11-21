From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Thu, 21 Nov 2024 17:56:12 +0000
Message-ID: <349714.rc1852614755@nixpkgs.nixlore.dev>
In-Reply-To: <349714.rc1852580655@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev> <349714.rc1852580655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#discussion_r1852614755
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nagstamon/package.nix b/pkgs/by-name/na/nagstamon/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  buildInputs = [
> +    qt6Packages.qtmultimedia
> +    qt6Packages.qtbase
> +    qt6Packages.qtsvg
> +  ];
> +
> +  nativeBuildInputs = [ qt6Packages.wrapQtAppsHook ];

Hi,

Nop because is Qt app `wrapQtAppsHook` is needed.

Best Regards

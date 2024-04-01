From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] landrop: init at 0.4.0
Date: Mon, 01 Apr 2024 15:57:16 +0000
Message-ID: <288578.rc1546491150@nixpkgs.nixlore.dev>
In-Reply-To: <288578.rc1546471635@nixpkgs.nixlore.dev>
References: <288578@nixpkgs.nixlore.dev> <288578.rc1546471635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288578#discussion_r1546491150
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/landrop/package.nix b/pkgs/by-name/la/landrop/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    qt6.qmake
> +    qt6.wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [ libsodium ];

I think `qt6.qtbase` is propagated when using the `qt6.qmake` hook. And AFAICT the entire gui is opened/controlled by the taskbar applet/icon.

I haven't actually tried it on my phone, but I'll do that now.

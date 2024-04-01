From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] landrop: init at 0.4.0
Date: Mon, 01 Apr 2024 15:46:13 +0000
Message-ID: <288578.rc1546471635@nixpkgs.nixlore.dev>
In-Reply-To: <288578.patch.0d90f70d3b53@nixpkgs.nixlore.dev>
References: <288578@nixpkgs.nixlore.dev> <288578.patch.0d90f70d3b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288578#discussion_r1546471635
X-GitHub-Login: Aleksanaa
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

Do we need `qt6.qtbase` and `qt6.qtwayland`? I saw in the description that it comes with a GUI. It's possible that you installed these packages in profiles so that it works in your environment.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Sun, 10 Mar 2024 17:29:50 +0000
Message-ID: <294622.rc1518903985@nixpkgs.nixlore.dev>
In-Reply-To: <294622.rc1518874356@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.rc1518874356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1518903985
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    openssl
> +    groff
> +    xorg.libXmu
> +    xorg.libXext
> +    xorg.libXt
> +  ];
> +
> +  nativeBuildInputs = [ copyDesktopItems ];

Out of curiosity, what's it for?

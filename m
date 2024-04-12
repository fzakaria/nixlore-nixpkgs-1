From: "merspieler" <merspieler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hidviz: Init at 0.2
Date: Fri, 12 Apr 2024 23:49:11 +0000
Message-ID: <303695.rc1563371481@nixpkgs.nixlore.dev>
In-Reply-To: <303695.rc1563317702@nixpkgs.nixlore.dev>
References: <303695@nixpkgs.nixlore.dev> <303695.rc1563317702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303695#discussion_r1563371481
X-GitHub-Login: merspieler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hidviz/package.nix b/pkgs/by-name/hi/hidviz/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/hidviz/hidviz";
> +    description = "A GUI application for in-depth analysis of USB HID class devices.";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [];

No idea who might use it

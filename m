From: "EwuUwe" <EwuUwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parabolic: init at 2023.12.0
Date: Mon, 08 Jan 2024 14:57:17 +0000
Message-ID: <279341.rc1444782694@nixpkgs.nixlore.dev>
In-Reply-To: <279341.rc1444494131@nixpkgs.nixlore.dev>
References: <279341@nixpkgs.nixlore.dev> <279341.rc1444494131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279341#discussion_r1444782694
X-GitHub-Login: EwuUwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    gtk4
> +    libadwaita
> +    glib
> +    gdk-pixbuf
> +  ];
> +
> +  postInstall = ''
> +    substituteInPlace NickvisionTubeConverter.Shared/Linux/org.nickvision.tubeconverter.desktop.in --replace '@EXEC@' "NickvisionTubeConverter.GNOME"

Yes, seems to work the same as before

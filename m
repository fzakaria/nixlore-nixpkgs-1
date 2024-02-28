From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Wed, 28 Feb 2024 13:25:47 +0000
Message-ID: <287908.rc1505962095@nixpkgs.nixlore.dev>
In-Reply-To: <287908.rc1501684251@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.rc1501684251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1505962095
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/sillytavern.desktop b/pkgs/by-name/si/sillytavern/sillytavern.desktop
> @@ -0,0 +1,9 @@
> +[Desktop Entry]
> +Type=Application
> +Icon=sillytavern
> +Name=SillyTavern
> +Exec=sillytavern
> +Terminal=true
> +Hidden=false
> +Categories=Education

I would say go with `Network;Chat`, where chat is listed as an [Additional Category](https://specifications.freedesktop.org/menu-spec/latest/apas02.html) in the freedesktop spec.

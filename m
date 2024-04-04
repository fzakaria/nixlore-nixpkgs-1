From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Thu, 04 Apr 2024 19:35:38 +0000
Message-ID: <287908.rc1552321119@nixpkgs.nixlore.dev>
In-Reply-To: <287908.rc1501684251@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.rc1501684251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1552321119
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

For easy committing:

```suggestion
Categories=Network;Chat
```

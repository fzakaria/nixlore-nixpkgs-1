From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpiod: add option to enable dbus-based tools (gpio-manager + gpiocli)
Date: Tue, 13 Jan 2026 20:26:46 +0000
Message-ID: <425547.rc2688021611@nixpkgs.nixlore.dev>
In-Reply-To: <425547.patch.b4faedbe7913@nixpkgs.nixlore.dev>
References: <425547@nixpkgs.nixlore.dev> <425547.patch.b4faedbe7913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425547#discussion_r2688021611
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgpiod/package.nix b/pkgs/by-name/li/libgpiod/package.nix
> @@ -6,7 +6,10 @@
>    autoreconfHook,
>    autoconf-archive,
>    pkg-config,
> +  libgudev,
> +  glib,
>    enable-tools ? true,
> +  enable-dbus ? false,

I'd enable it by default

```suggestion
  enable-dbus ? true,
```

From: "sascha8a" <sascha8a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxglove-studio: init at 2.37.0
Date: Wed, 25 Jun 2025 08:12:54 +0000
Message-ID: <417985.rc2166087939@nixpkgs.nixlore.dev>
In-Reply-To: <417985.rc2164107879@nixpkgs.nixlore.dev>
References: <417985@nixpkgs.nixlore.dev> <417985.rc2164107879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417985#discussion_r2166087939
X-GitHub-Login: sascha8a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    libxcb
> +    libxkbcommon
> +    mesa
> +    nspr
> +    nss
> +    pango
> +    udev
> +    x11basic

Thank you for the feedback. 

I've built the package with the below subset of packages and tested all the basic functionality - seem to work fine.
See the below package subset / my force push.

```
  buildInputs = [
    alsa-lib
    at-spi2-core
    gtk3
    libappindicator
    libdrm
    libgbm
    libnotify
    libxcb
    nss
  ];
```

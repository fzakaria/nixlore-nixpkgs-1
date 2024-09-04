From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: disable update notification
Date: Wed, 04 Sep 2024 19:39:44 +0000
Message-ID: <338703.rc1744322767@nixpkgs.nixlore.dev>
In-Reply-To: <338703.rc1741201769@nixpkgs.nixlore.dev>
References: <338703@nixpkgs.nixlore.dev> <338703.rc1741201769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338703#discussion_r1744322767
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
> @@ -243,6 +243,7 @@ let
>          --prefix XDG_DATA_DIRS   : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH:${addDriverRunpath.driverLink}/share" \
>          --set CHROME_WRAPPER  "google-chrome-$dist" \
>          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> +        --add-flags "--simulate-outdated-no-au='Tue, 31 Dec 2099 23:59:59 GMT'" \

But anyway, here's the trace of "hello world" passed as `commandLineArgs`.

![image](https://github.com/user-attachments/assets/418f336b-a7d5-45c4-8248-0e37f8230e69)

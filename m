From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce.xfce4-settings: add integration with colord and fix Upower
Date: Thu, 27 Jun 2024 23:55:17 +0000
Message-ID: <323010.rc1657935031@nixpkgs.nixlore.dev>
In-Reply-To: <323010.patch.baa17b510a4a@nixpkgs.nixlore.dev>
References: <323010@nixpkgs.nixlore.dev> <323010.patch.baa17b510a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323010#discussion_r1657935031
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/xfce4-settings/default.nix b/pkgs/desktops/xfce/core/xfce4-settings/default.nix
> @@ -9,8 +9,11 @@
>  , libxfce4util
>  , libxklavier
>  , upower
> +, withUpower ? true
>  , xfconf
>  , xf86inputlibinput
> +, colord
> +, withColord ? false

I guess you can have this enabled by default since the default on upstream is `auto`, and I will expect it built by default when colord is presented in builder sandbox.

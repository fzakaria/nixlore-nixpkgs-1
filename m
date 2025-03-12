From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Wed, 12 Mar 2025 13:45:11 +0000
Message-ID: <387294.rc1991538603@nixpkgs.nixlore.dev>
In-Reply-To: <387294.patch.2a66805e83a0@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev> <387294.patch.2a66805e83a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#discussion_r1991538603
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -294,6 +294,7 @@ let
>      nativeBuildInputs =
>        [
>          ninja
> +        gnChromium

This is the commit (2c58396b0738e943943a6dddd1678fd13c609d29) I was pinged in private by @teutat3s originally.

This change looks good.

There is a lot of stuff like this in `chromium/common.nix` (and `default.nix` and `browser.nix` fwiw) that I may get around to refactor eventually.

From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appium-inspector: init at 2024.3.1
Date: Tue, 27 Feb 2024 16:36:29 +0000
Message-ID: <286487.rc1504583183@nixpkgs.nixlore.dev>
In-Reply-To: <286487.rc1504417168@nixpkgs.nixlore.dev>
References: <286487@nixpkgs.nixlore.dev> <286487.rc1504417168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286487#discussion_r1504583183
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +, makeWrapper
> +, electron_13
> +, makeDesktopItem
> +, stdenv
> +, lib
> +}:
> +let
> +  electron = electron_13;

I also mentioned this to the upstream maintainers, it doesn't work on anything newer unfortunately 
see https://github.com/appium/appium-inspector/issues/1321#issuecomment-1926911425

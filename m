From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for jsaddle libs
Date: Tue, 30 Apr 2024 07:06:12 +0000
Message-ID: <307853.rc1584238908@nixpkgs.nixlore.dev>
In-Reply-To: <307853.patch.dace374b2513@nixpkgs.nixlore.dev>
References: <307853@nixpkgs.nixlore.dev> <307853.patch.dace374b2513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307853#discussion_r1584238908
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -177257,8 +177255,7 @@ self: {
>         sha256 = "0r8payj72akz951jmv7frllj8cxpwgjyci7gad7250s7nmnd9f1s";
>         description = "Interface for JavaScript that works with GHCJS and GHC";
>         license = lib.licenses.mit;
> -       hydraPlatforms = lib.platforms.none;
> -       broken = true;
> +       badPlatforms = lib.platforms.linux;

Looks, like you didn’t rerun the script?

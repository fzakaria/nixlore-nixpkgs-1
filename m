From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qutebrowser: reinit at 3.0.2
Date: Sat, 04 Nov 2023 02:55:02 +0000
Message-ID: <265364.rc1382322840@nixpkgs.nixlore.dev>
In-Reply-To: <265364.rc1382312759@nixpkgs.nixlore.dev>
References: <265364@nixpkgs.nixlore.dev> <265364.rc1382312759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265364#discussion_r1382322840
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -339,5 +339,6 @@ let
>  
>    finalScope = baseScope.overrideScope(final: prev: {
>      qttranslations = bootstrapScope.qttranslations;
> +    qutebrowser = final.callPackage ../../../../applications/networking/browsers/qutebrowser { };

I don't think `qutebrowser-qt5` is the right name either.

This is the package that was called `qutebrowser` before that name was stolen from it.

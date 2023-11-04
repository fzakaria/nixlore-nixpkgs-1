From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qutebrowser: reinit at 3.0.2
Date: Sat, 04 Nov 2023 09:09:41 +0000
Message-ID: <265364.rc1382360224@nixpkgs.nixlore.dev>
In-Reply-To: <265364.rc1382312759@nixpkgs.nixlore.dev>
References: <265364@nixpkgs.nixlore.dev> <265364.rc1382312759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265364#discussion_r1382360224
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -339,5 +339,6 @@ let
>  
>    finalScope = baseScope.overrideScope(final: prev: {
>      qttranslations = bootstrapScope.qttranslations;
> +    qutebrowser = final.callPackage ../../../../applications/networking/browsers/qutebrowser { };

> is there any specific reasons why you need qt5 qutebrowser at all?

Qt 5 can be cross-compiled while Qt 6 cannot.

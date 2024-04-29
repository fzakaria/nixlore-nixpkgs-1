From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for jsaddle libs
Date: Mon, 29 Apr 2024 21:54:07 +0000
Message-ID: <307853.rc1583826149@nixpkgs.nixlore.dev>
In-Reply-To: <307853.patch.dace374b2513@nixpkgs.nixlore.dev>
References: <307853@nixpkgs.nixlore.dev> <307853.patch.dace374b2513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307853#discussion_r1583826149
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -629,6 +629,7 @@ unsupported-platforms:
>    Jazzkell:                                     [ platforms.darwin ] # depends on Euterpea
>    jsaddle-hello:                                [ platforms.darwin ] # depends on jsaddle-webkit2gtk
>    jsaddle-webkit2gtk:                           [ platforms.darwin ]
> +  jsaddle-wkwebview:                            [ platforms.linux  ] # only builds on darwin

Since we know that only one plattform is supported, I’d recommend using the `supported-platforms` list further below.

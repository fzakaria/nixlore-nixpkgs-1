From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: add wrapGAppsHook
Date: Mon, 08 Apr 2024 18:34:22 +0000
Message-ID: <302577.rc1556259101@nixpkgs.nixlore.dev>
In-Reply-To: <302577.patch.75d6be6c9984@nixpkgs.nixlore.dev>
References: <302577@nixpkgs.nixlore.dev> <302577.patch.75d6be6c9984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302577#discussion_r1556259101
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -43,7 +44,7 @@
>  , odbcSupport ? false
>  , odbcPackages ? [ unixODBC ]
>  , opensslPackage ? openssl
> -, wxPackages ? [ libGL libGLU wxGTK xorg.libX11 ]
> +, wxPackages ? [ libGL libGLU wxGTK xorg.libX11 wrapGAppsHook ]

I think wrapGAppsHook should go in nativeBuildInputs, but this wxPackages goes in buildInputs.

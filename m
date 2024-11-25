From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onthespot: 0.5 -> 1.0.4
Date: Mon, 25 Nov 2024 00:48:58 +0000
Message-ID: <356878.rc1855648303@nixpkgs.nixlore.dev>
In-Reply-To: <356878.patch.88a215d87c65@nixpkgs.nixlore.dev>
References: <356878@nixpkgs.nixlore.dev> <356878.patch.88a215d87c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356878#discussion_r1855648303
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onthespot/package.nix b/pkgs/by-name/on/onthespot/package.nix
> @@ -45,18 +49,19 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    ];
>  
>    postInstall = ''
> -    install -Dm444 $src/src/onthespot/resources/icon.png $out/share/icons/hicolor/256x256/apps/onthespot.png
> +    install -Dm444 $src/src/onthespot/resources/icons/onthespot.png $out/share/icons/hicolor/256x256/apps/onthespot.png
>    '';
>  
>    preFixup = ''

Do we still need this preFixup? I just tested it without and it works fine (I did have to manually apply the PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION variable)

I don't know why it's previewing all of that other stuff

From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mytetra: fix build
Date: Fri, 27 Oct 2023 13:53:58 +0000
Message-ID: <263371.rc1374620346@nixpkgs.nixlore.dev>
In-Reply-To: <263371.rc1374605414@nixpkgs.nixlore.dev>
References: <263371@nixpkgs.nixlore.dev> <263371.rc1374605414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263371#discussion_r1374620346
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/mytetra/default.nix b/pkgs/applications/office/mytetra/default.nix
> @@ -23,6 +23,9 @@ mkDerivation rec {
>  
>      substituteInPlace app/src/views/mainWindow/MainWindow.cpp \
>        --replace ":/resource/pic/logo.svg" "$out/share/icons/hicolor/48x48/apps/mytetra.png"
> +
> +    substituteInPlace thirdParty/mimetex/mimetex.c \

Ah, good idea.

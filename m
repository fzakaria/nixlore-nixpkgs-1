From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Sun, 04 May 2025 03:40:20 +0000
Message-ID: <384691.rc2072512143@nixpkgs.nixlore.dev>
In-Reply-To: <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2072512143
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -112,10 +112,10 @@ let
>          ++ lib.optional pulseSupport libpulseaudio
>          ++ lib.optional pipewireSupport pipewire;
>  
> +
>        cmakeFlags = [
>          "-D server=OFF"
>          "-D bundled-celt=ON"
> -        "-D bundled-opus=OFF"

A little clarification for the commit title:
>  mumble: Remove superfluous bundled-opus option

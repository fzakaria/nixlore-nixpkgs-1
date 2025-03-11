From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Tue, 11 Mar 2025 23:49:18 +0000
Message-ID: <384691.rc1990311548@nixpkgs.nixlore.dev>
In-Reply-To: <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.patch.50a753f1e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r1990311548
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -121,7 +121,6 @@ let
>          "-D bundled-gsl=OFF"
>          # "-D bundled-renamenoise=OFF" # not packaged in nixpkgs yet
>          "-D update=OFF"
> -        "-D overlay-xcompile=OFF"

But these options are for the client? So why removing it?

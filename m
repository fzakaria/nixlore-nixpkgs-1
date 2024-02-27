From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyradio: 0.9.1 -> 0.9.2.25
Date: Tue, 27 Feb 2024 11:20:51 +0000
Message-ID: <291343.rc1504068914@nixpkgs.nixlore.dev>
In-Reply-To: <291343.rc1503772706@nixpkgs.nixlore.dev>
References: <291343@nixpkgs.nixlore.dev> <291343.rc1503772706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291343#discussion_r1504068914
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pyradio/default.nix b/pkgs/applications/audio/pyradio/default.nix
> @@ -36,6 +39,9 @@ python3Packages.buildPythonApplication rec {
>    meta = with lib; {
>      homepage = "http://www.coderholic.com/pyradio/";
>      description = "Curses based internet radio player";
> +    longDescription = ''
> +      Needs mpv, mplayer or vlc installed as a backend.

> That seems rather random. Do we have some doc we can link instead?

I've removed that section.

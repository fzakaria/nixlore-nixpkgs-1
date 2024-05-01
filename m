From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.quack: fix info
Date: Wed, 01 May 2024 09:40:03 +0000
Message-ID: <308221.rc1586069023@nixpkgs.nixlore.dev>
In-Reply-To: <308221.patch.e7fe9d6f937a@nixpkgs.nixlore.dev>
References: <308221@nixpkgs.nixlore.dev> <308221.patch.e7fe9d6f937a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308221#discussion_r1586069023
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/quack.nix b/pkgs/applications/video/mpv/scripts/quack.nix
> @@ -24,8 +26,8 @@ buildLua rec {
>        The volume is linearly increased back up to its original level.
>        Repeated seeks before the transition is done work as well.
>      '';
> -    homepage = "https://github.com/CounterPillow/quack";
> -    license = lib.licenses.gpl3;
> +    homepage = "https://github.com/CounterPillow/mpv-quack";

Thanks for the catch  <3

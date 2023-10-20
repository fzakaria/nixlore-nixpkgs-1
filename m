From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pipewire 0.3.83
Date: Fri, 20 Oct 2023 10:07:09 +0000
Message-ID: <262148.rc1366764677@nixpkgs.nixlore.dev>
In-Reply-To: <262148.rc1366756085@nixpkgs.nixlore.dev>
References: <262148@nixpkgs.nixlore.dev> <262148.rc1366756085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262148#discussion_r1366764677
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -181,7 +167,6 @@ let
>        "-Dgstreamer=${mesonEnableFeature gstreamerSupport}"
>        "-Dsystemd-system-service=${mesonEnableFeature enableSystemd}"
>        "-Dudev=${mesonEnableFeature (!enableSystemd)}"
> -      "-Dudevrulesdir=${placeholder "out"}/lib/udev/rules.d"

That is still necessary, I think it got lost in the rebases somewhere. I'll put it back when I'm back home in like an hour.

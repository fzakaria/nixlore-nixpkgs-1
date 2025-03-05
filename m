From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-24.11] Firefox: 135.0.1 -> 136.0, 128.7.0esr -> 128.8.0esr
Date: Wed, 05 Mar 2025 08:51:10 +0000
Message-ID: <387145.rc1980955930@nixpkgs.nixlore.dev>
In-Reply-To: <387145.rc1980950349@nixpkgs.nixlore.dev>
References: <387145@nixpkgs.nixlore.dev> <387145.rc1980950349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387145#discussion_r1980955930
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -453,7 +454,6 @@ buildStdenv.mkDerivation {
>      libGLU
>      libevent
>      libjpeg
> -    libpng

Oops, yeah.

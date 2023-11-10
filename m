From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] encfs,grass,mayavi,aggdraw,vorbis-tools: fix builds on staging-next
Date: Fri, 10 Nov 2023 17:42:52 +0000
Message-ID: <266681.rc1389699188@nixpkgs.nixlore.dev>
In-Reply-To: <266681.patch.58f06c41b583@nixpkgs.nixlore.dev>
References: <266681@nixpkgs.nixlore.dev> <266681.patch.58f06c41b583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266681#discussion_r1389699188
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/grass/default.nix b/pkgs/applications/gis/grass/default.nix
> @@ -81,12 +81,13 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    strictDeps = true;
>  
> -  # On Darwin the installer tries to symlink the help files into a system

Good catch !

From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: use pkgs.autoAddDriverRunpath
Date: Sun, 31 Mar 2024 01:24:21 +0000
Message-ID: <300287.rc1545521466@nixpkgs.nixlore.dev>
In-Reply-To: <300287.rc1545506376@nixpkgs.nixlore.dev>
References: <300287@nixpkgs.nixlore.dev> <300287.rc1545506376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300287#discussion_r1545521466
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -84,10 +84,8 @@ stdenv'.mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> -    autoPatchelfHook

@SomeoneSerge upstream vendors patched FFmpeg binary libraries and I kinda got tired of fighting their packaging to patch them out, so `autoPatchelf` let me just stop worrying and let it work. Agree I should have added some verbiage explaining it at some point -- that's a miss on my part.

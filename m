From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: use pkgs.autoAddDriverRunpath
Date: Sat, 30 Mar 2024 22:39:19 +0000
Message-ID: <300287.rc1545506376@nixpkgs.nixlore.dev>
In-Reply-To: <300287.patch.0df9f80d634b@nixpkgs.nixlore.dev>
References: <300287@nixpkgs.nixlore.dev> <300287.patch.0df9f80d634b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300287#discussion_r1545506376
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -84,10 +84,8 @@ stdenv'.mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> -    autoPatchelfHook

It's odd there's no comment explaining what exactly autopatchelf's responsibility here is

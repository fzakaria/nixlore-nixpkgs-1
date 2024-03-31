From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: use pkgs.autoAddDriverRunpath
Date: Sun, 31 Mar 2024 20:02:17 +0000
Message-ID: <300287.rc1545794203@nixpkgs.nixlore.dev>
In-Reply-To: <300287.patch.0df9f80d634b@nixpkgs.nixlore.dev>
References: <300287@nixpkgs.nixlore.dev> <300287.patch.0df9f80d634b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300287#discussion_r1545794203
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -84,10 +85,10 @@ stdenv'.mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> -    autoPatchelfHook
> +    autoAddDriverRunpath

Moved out of `optionals`

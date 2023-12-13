From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: fix pkg-config files
Date: Wed, 13 Dec 2023 10:33:15 +0000
Message-ID: <273652.rc1425160688@nixpkgs.nixlore.dev>
In-Reply-To: <273652.patch.5621fb9e2dc5@nixpkgs.nixlore.dev>
References: <273652@nixpkgs.nixlore.dev> <273652.patch.5621fb9e2dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273652#discussion_r1425160688
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -70,13 +66,19 @@ stdenv.mkDerivation rec {
>      libuv
>      libwebsockets'
>      openssl
> +    uthash
>    ] ++ lib.optional withSystemd systemd;
>  
>    cmakeFlags = [

Use lib.cmake* functions

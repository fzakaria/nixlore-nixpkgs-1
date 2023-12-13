From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: fix pkg-config files
Date: Wed, 13 Dec 2023 10:47:40 +0000
Message-ID: <273652.rc1425177260@nixpkgs.nixlore.dev>
In-Reply-To: <273652.rc1425160159@nixpkgs.nixlore.dev>
References: <273652@nixpkgs.nixlore.dev> <273652.rc1425160159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273652#discussion_r1425177260
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -12,6 +12,7 @@
>  , openssl
>  , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
>  , systemd
> +, uthash

As far as I see in nixpkgs we always try not to use bundled dependencies if possible.

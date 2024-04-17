From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-redis-exporter: allow `AF_UNIX`
Date: Wed, 17 Apr 2024 05:17:42 +0000
Message-ID: <304205.rc1568226398@nixpkgs.nixlore.dev>
In-Reply-To: <304205.rc1566691261@nixpkgs.nixlore.dev>
References: <304205@nixpkgs.nixlore.dev> <304205.rc1566691261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304205#discussion_r1568226398
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/redis.nix b/nixos/modules/services/monitoring/prometheus/exporters/redis.nix
> @@ -9,6 +9,7 @@ in
>    port = 9121;
>    serviceOpts = {
>      serviceConfig = {
> +      RestrictAddressFamilies = [ "AF_INET" "AF_INET6" "AF_UNIX" ];

Oki, doing that then :+1:

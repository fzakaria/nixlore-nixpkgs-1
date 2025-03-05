From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Wed, 05 Mar 2025 12:35:54 +0000
Message-ID: <387274.rc1981319164@nixpkgs.nixlore.dev>
In-Reply-To: <387274.rc1981236992@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev> <387274.rc1981236992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274#discussion_r1981319164
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,291 @@
> [...]
> +          };
> +          http.issuer = mkOption {
> +            type = types.str;
> +            default = "http://[::]:8080/";
> +          };
> +          http.trusted_proxies = mkOption {
> +            type = types.listOf (types.str);
> +            default = [ "192.168.0.0/16" "172.16.0.0/12" "10.0.0.0/10" "127.0.0.1/8" "fd00::/8" "::1/128" ];

Fixed, regarding unix socket: I'll have to test to answer that question.

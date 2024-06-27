From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 27 Jun 2024 11:15:57 +0000
Message-ID: <322815.rc1656952751@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1656952751
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,357 @@
> [...]
> +          type = types.port;
> +          default = 8174;
> +          description = "Port to bind on for API connections relied by the reverse proxy/tls terminator.";
> +        };
> +        bind = mkOption {
> +          type = types.str;
> +          default = "127.0.0.1";
> +          description = "Address to bind on for API connections relied by the reverse proxy/tls terminator. Usually starting with `fedimint://`";

The default is not really matching the description

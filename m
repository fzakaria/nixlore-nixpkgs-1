From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-deluge-exporter: init at 2.4.0-unstable-2024-06-02
Date: Sat, 08 Jun 2024 22:07:50 +0000
Message-ID: <317107.rc1632119670@nixpkgs.nixlore.dev>
In-Reply-To: <317107.patch.1bb9bf32b7fd@nixpkgs.nixlore.dev>
References: <317107@nixpkgs.nixlore.dev> <317107.patch.1bb9bf32b7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317107#discussion_r1632119670
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/deluge.nix b/nixos/modules/services/monitoring/prometheus/exporters/deluge.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    delugePasswordFile = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = ''
> +        Password to connect to deluge server.
> +
> +        Unsafe. Prefer using delugePasswordFile option.

This is probably an accidental copypaste

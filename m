From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Sat, 27 Sep 2025 12:48:25 +0000
Message-ID: <411771.rc2384123606@nixpkgs.nixlore.dev>
In-Reply-To: <411771.rc2384057133@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.rc2384057133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2384123606
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,105 @@
> [...]
> +      description = ''
> +        Perses Web interface port.
> +      '';
> +    };
> +
> +    listenAddress = mkOption {
> +      type = types.str;
> +      default = "127.0.0.1";

Keeping it empty should result in ":port" in the settings which would then default to localhost on v6 and v4

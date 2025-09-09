From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sillytavern: add it
Date: Tue, 09 Sep 2025 16:09:13 +0000
Message-ID: <418452.rc2334129962@nixpkgs.nixlore.dev>
In-Reply-To: <418452.rc2334076073@nixpkgs.nixlore.dev>
References: <418452@nixpkgs.nixlore.dev> <418452.rc2334076073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418452#discussion_r2334129962
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
> @@ -0,0 +1,173 @@
> [...]
> +        type = lib.types.str;
> +        default = defaultGroup;
> +        description = ''
> +          Group account under which the web-application run.
> +        '';
> +      };
> +
> +      package = lib.mkOption {

Done.

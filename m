From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale-cert: init
Date: Wed, 09 Oct 2024 20:35:00 +0000
Message-ID: <347579.rc1794192611@nixpkgs.nixlore.dev>
In-Reply-To: <347579.patch.c90fe8052d3c@nixpkgs.nixlore.dev>
References: <347579@nixpkgs.nixlore.dev> <347579.patch.c90fe8052d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347579#discussion_r1794192611
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-cert.nix b/nixos/modules/services/networking/tailscale-cert.nix
> @@ -0,0 +1,143 @@
> [...]
> +      '';
> +    };
> +
> +    certFile = lib.mkOption {
> +      type = lib.types.str;
> +      default = "${cfg.domain}.crt";
> +      defaultText = lib.literalExpression "config.${opt.domain}.crt";
> +      description = "File name for cert under <option>services.tailscale-cert.dataDir</option>";

We can still use <option> after the switch to markdown in the documentation? TIL :)

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 13 Apr 2025 05:57:19 +0000
Message-ID: <385145.rc2040937989@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r2040937989
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -0,0 +1,205 @@
> [...]
> +          An environment file as defined in {manpage}`systemd.exec(5)`.
> +
> +          Configuration provided in this file will override those from
> +          [configDir](#opt-services.opencloud.configDir)/opencloud.yaml.
> +        '';
> +      };
> +
> +      user = lib.mkOption {

Does this really need to be configurable?

From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Fri, 20 Feb 2026 12:45:26 +0000
Message-ID: <398667.rc2833035918@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2772652674@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2772652674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2833035918
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,428 @@
> [...]
> +                    This is optional, but HIGHLY recommended for the best experience.
> +                    If this is read only, Headplane will show your configuration settings
> +                    in the Web UI, but they cannot be changed.
> +                  '';
> +                  example = "/etc/headscale/config.yaml";
> +                };
> +
> +                config_strict = mkOption {

Done

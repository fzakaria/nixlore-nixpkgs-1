From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmalert: support multiple instances
Date: Mon, 09 Jun 2025 08:39:26 +0000
Message-ID: <410856.rc2135299968@nixpkgs.nixlore.dev>
In-Reply-To: <410856.rc2134661878@nixpkgs.nixlore.dev>
References: <410856@nixpkgs.nixlore.dev> <410856.rc2134661878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410856#discussion_r2135299968
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vmalert.nix b/nixos/modules/services/monitoring/vmalert.nix
> @@ -33,124 +33,171 @@ let
> [...]
> +
> +                  "rule" = mkOption {
> +                    type = with types; listOf path;
> +                    description = ''
> +                      Path to the files with alerting and/or recording rules.
> +
> +                      ::: {.note}
> +                      Consider using the {option}`services.vmalert.rules` option as a convenient alternative for declaring rules

Fixed, thanks!

From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vmalert: support multiple instances
Date: Sun, 08 Jun 2025 12:11:51 +0000
Message-ID: <410856.rc2134661878@nixpkgs.nixlore.dev>
In-Reply-To: <410856.patch.0d46fda9746f@nixpkgs.nixlore.dev>
References: <410856@nixpkgs.nixlore.dev> <410856.patch.0d46fda9746f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410856#discussion_r2134661878
X-GitHub-Login: yorickvP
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

This doc is outdated now I think?

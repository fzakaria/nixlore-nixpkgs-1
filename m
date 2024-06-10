From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio-exporter: remove
Date: Mon, 10 Jun 2024 19:11:07 +0000
Message-ID: <318841.rc1633716451@nixpkgs.nixlore.dev>
In-Reply-To: <318841.patch.43990c54280c@nixpkgs.nixlore.dev>
References: <318841@nixpkgs.nixlore.dev> <318841.patch.43990c54280c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318841#discussion_r1633716451
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
> @@ -279,13 +279,19 @@ let
> [...]
> -       (opt: lib.mkRemovedOptionModule [ "services" "prometheus" "${opt}" ] ''
> -         The prometheus exporters are now configured using `services.prometheus.exporters'.
> -         See the 18.03 release notes for more information.
> -       '' ));
> +      (opt: lib.mkRemovedOptionModule [ "services" "prometheus" "${opt}" ] ''
> +        The prometheus exporters are now configured using `services.prometheus.exporters'.
> +        See the 18.03 release notes for more information.
> +      '' ))

Lets drop those very old mkRemovedOptionModule

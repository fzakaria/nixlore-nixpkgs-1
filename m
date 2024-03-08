From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-nats-exporter: new module
Date: Fri, 08 Mar 2024 06:12:06 +0000
Message-ID: <291321.rc1517206715@nixpkgs.nixlore.dev>
In-Reply-To: <291321.patch.2e10f813fe21@nixpkgs.nixlore.dev>
References: <291321@nixpkgs.nixlore.dev> <291321.patch.2e10f813fe21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291321#discussion_r1517206715
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nats.nix b/nixos/modules/services/monitoring/prometheus/exporters/nats.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +let
> +
> +  cfg = config.services.prometheus.exporters.nats;
> +
> +in
> +{
> +  port = 7777;

Most likely `port` is leftover from testing.

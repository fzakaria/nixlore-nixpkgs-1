From: "Noodlesalat" <Noodlesalat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ping_exporter: init at 1.1.0
Date: Sun, 24 Dec 2023 18:33:55 +0000
Message-ID: <266283.rc1435866191@nixpkgs.nixlore.dev>
In-Reply-To: <266283.rc1412896309@nixpkgs.nixlore.dev>
References: <266283@nixpkgs.nixlore.dev> <266283.rc1412896309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266283#discussion_r1435866191
X-GitHub-Login: Noodlesalat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/ping.nix b/nixos/modules/services/monitoring/prometheus/exporters/ping.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # for the exporter's systemd service. One of
> +  # `serviceOpts.script` and `serviceOpts.serviceConfig.ExecStart`
> +  # has to be specified here. This will be merged with the default
> +  # service configuration.
> +  serviceOpts = {
> +    serviceConfig = {
> +      CapabilityBoundingSet = [ "CAP_NET_RAW" ];
> +      AmbientCapabilities = [ "CAP_NET_RAW" ];

Changes applied :)

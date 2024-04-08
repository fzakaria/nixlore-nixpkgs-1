From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-nats-exporter: new module
Date: Mon, 08 Apr 2024 13:00:28 +0000
Message-ID: <291321.rc1555807331@nixpkgs.nixlore.dev>
In-Reply-To: <291321.patch.2e10f813fe21@nixpkgs.nixlore.dev>
References: <291321@nixpkgs.nixlore.dev> <291321.patch.2e10f813fe21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291321#discussion_r1555807331
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nats.nix b/nixos/modules/services/monitoring/prometheus/exporters/nats.nix
> @@ -0,0 +1,34 @@
> +{ config, lib, pkgs, options }:

```suggestion
{ config, lib, pkgs, options, ... }:
```

modules need to leave room for unspecified arguments as you never know when new ones could be added

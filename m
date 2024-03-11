From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-nats-exporter: new module
Date: Mon, 11 Mar 2024 08:00:15 +0000
Message-ID: <291321.c1987819917@nixpkgs.nixlore.dev>
In-Reply-To: <291321@nixpkgs.nixlore.dev>
References: <291321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291321#issuecomment-1987819917
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works as expected.
> 
> ```
>      networking.firewall.allowedTCPPorts = [
>        config.services.prometheus.exporters.nats.port
>      ];
> 
>     services.prometheus = {
>       exporters = {
>         nats = {
>           enable = true;
>           extraFlags = [ "-varz" "-jsz=all" ];
>         };
>       };
>     };
> ```

Thanks for reviewing!

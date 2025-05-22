From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] livekit-ingress: init
Date: Thu, 22 May 2025 15:58:16 +0000
Message-ID: <409757.rc2102908920@nixpkgs.nixlore.dev>
In-Reply-To: <409757.patch.aefa79cfc95b@nixpkgs.nixlore.dev>
References: <409757@nixpkgs.nixlore.dev> <409757.patch.aefa79cfc95b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409757#discussion_r2102908920
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit-ingress.nix b/nixos/modules/services/networking/livekit-ingress.nix
> @@ -0,0 +1,163 @@
> [...]
> +          to = cfg.settings.rtc_config.port_range_end;
> +        }
> +      ];
> +    };
> +
> +    systemd.services.livekit-ingress = {
> +      description = "LiveKit Ingress server";
> +      documentation = [ "https://docs.livekit.io" ];

```suggestion
      documentation = [ "https://docs.livekit.io/home/self-hosting/ingress/" ];
```

Probably the more useful entrypoint.

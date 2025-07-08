From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Tue, 08 Jul 2025 07:59:58 +0000
Message-ID: <392292.rc2191773872@nixpkgs.nixlore.dev>
In-Reply-To: <392292.r2996444617@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev> <392292.r2996444617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#discussion_r2191773872
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -471,7 +471,7 @@ In addition to numerous new and upgraded packages, this release includes the fol
>  
>  - [EVCC](https://evcc.io) is an EV charge controller with PV integration. It supports a multitude of chargers, meters, vehicle APIs and more and ties that together with a well-tested backend and a lightweight web frontend. Available as [services.evcc](#opt-services.evcc.enable).
>  
> -- [expressvpn](https://www.expressvpn.com), the CLI client for ExpressVPN. Available as [services.expressvpn](#opt-services.expressvpn.enable).
> +- [expressvpn](https://www.expressvpn.com), the CLI client for ExpressVPN. Available as [services.expressvpn]. (Renamed to [services.expressvpn-service](#opt-services.expressvpn-service.enable) in ExpressVPN version 4 gui client).

Would like to ask why the rename to `services.expressvpn-service`? This in itself didn't add more meaning to the option name and but made it more verbose. This includes many places in the PR.

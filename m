From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mailpit: init
Date: Mon, 13 Jul 2026 09:53:24 +0000
Message-ID: <329657.c4956683698@nixpkgs.nixlore.dev>
In-Reply-To: <329657@nixpkgs.nixlore.dev>
References: <329657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329657#issuecomment-4956683698
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from GSOC 2026 ideas: https://gsoc-explorer.vercel.app/ideas/nixos-foundation/#migrate-some-nixos-modules-to-modular-services

> [Modular services](https://nixos.org/manual/nixos/stable/#modular-services)
are a new NixOS feature to reduce evaluation time as more service modules are written, contrasting the historic evaluation time increases as the [central module list](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/module-list.nix)
increased, while also supporting more flexible usage patterns like multiple instances of a service type on the same host.
> The workflow:
>
> - Pick a NixOS service whose maintainers agree to the pilot project
> - Factor the core of the service into a modular services module, keeping the user-facing options of the NixOS module the same
> - Implement a very basic test for the modular service itself that only tests the functionality of the modular service (typically config file and launch), leaving proper integration tests to the NixOS test

@Ma27 with the instances option this would now be a perfect candidate for a 1:1 port as a modular service, WDYT?

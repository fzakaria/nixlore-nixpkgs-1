From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Fri, 28 Jun 2024 11:54:48 +0000
Message-ID: <313671.rc1658630698@nixpkgs.nixlore.dev>
In-Reply-To: <313671.rc1657120277@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev> <313671.rc1657120277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#discussion_r1658630698
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -23,6 +23,8 @@
>  
>  - [wg-access-server](https://github.com/freifunkMUC/wg-access-server/), an all-in-one WireGuard VPN solution with a web ui for connecting devices. Available at [services.wg-access-server](#opt-services.wg-access-server.enable).
>  
> +- [Suricata](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/applications/networking/ids/suricata/default.nix) (NixOS module), a free and open source, mature, fast and robust network threat detection engine.

What do I need to do, that something like this: `[services.suricata](#opt-services.suricata)` works?

I get:
> RuntimeError: failed to render manual manual.md
> bad local reference, id #opt-services.suricata not known

For now I removed the link...

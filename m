From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ping_exporter: init at 1.1.0
Date: Sat, 02 Dec 2023 23:54:38 +0000
Message-ID: <266283.rc1412897204@nixpkgs.nixlore.dev>
In-Reply-To: <266283.r1760990786@nixpkgs.nixlore.dev>
References: <266283@nixpkgs.nixlore.dev> <266283.r1760990786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266283#discussion_r1412897204
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -137,6 +137,8 @@
>  
>  - [c2FmZQ](https://github.com/c2FmZQ/c2FmZQ/), an application that can securely encrypt, store, and share files, including but not limited to pictures and videos. Available as [services.c2fmzq-server](#opt-services.c2fmzq-server.enable).
>  
> +- [ping_exporter](https://github.com/czerwonk/ping_exporter), a Prometheus exporter for ICMP echo requests. Available as [services.prometheus.exporters.ping](#opt-services.prometheus.exporters.ping.enable).
> +

please remove this from here and put it in rl-2405 since we missed the current rlease. You can still backport to 23.11 by attaching the backport label once you are in the nixos github org (you will get a automatic invite once this pr is merged).

From: "Noodlesalat" <Noodlesalat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ping_exporter: init at 1.1.0
Date: Sun, 24 Dec 2023 18:34:48 +0000
Message-ID: <266283.rc1435866227@nixpkgs.nixlore.dev>
In-Reply-To: <266283.rc1412897204@nixpkgs.nixlore.dev>
References: <266283@nixpkgs.nixlore.dev> <266283.rc1412897204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266283#discussion_r1435866227
X-GitHub-Login: Noodlesalat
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

Migrated to rl-2405

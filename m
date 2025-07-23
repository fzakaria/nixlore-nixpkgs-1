From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedify: init at 15.6.4-12495
Date: Wed, 23 Jul 2025 07:39:12 +0000
Message-ID: <415937.rc2224689511@nixpkgs.nixlore.dev>
In-Reply-To: <415937.patch.1c26e0e7a9b5@nixpkgs.nixlore.dev>
References: <415937@nixpkgs.nixlore.dev> <415937.patch.1c26e0e7a9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415937#discussion_r2224689511
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -54,6 +54,8 @@
>  
>  - [qBittorrent](https://www.qbittorrent.org/), is a bittorrent client programmed in C++ / Qt that uses libtorrent by Arvid Norberg. Available as [services.qbittorrent](#opt-services.qbittorrent.enable).
>  
> +- [Speedify](https://speedify.com/), a proprietary VPN which allows combining multiple internet connections (Wi-Fi, 4G, 5G, Ethernet, Starlink, Satellite, and more) to improve the stability, speed, and security of online experiences. Available as [services.speedify](#opt-services.speedify.enable).

@SuperSandro2000 , the ci complains about the `bad local reference, id #opt-services.speedify.enable not known`. But the PR should create that new option, right?

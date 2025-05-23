From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdt-client: init at 2.0.112
Date: Fri, 23 May 2025 16:03:53 +0000
Message-ID: <409140.rc2104908173@nixpkgs.nixlore.dev>
In-Reply-To: <409140.patch.c511669f332d@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev> <409140.patch.c511669f332d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140#discussion_r2104908173
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -12,6 +12,8 @@
>  
>  - [gtklock](https://github.com/jovanlanik/gtklock), a GTK-based lockscreen for Wayland. Available as [programs.gtklock](#opt-programs.gtklock.enable).
>  
> +- [rdt-client](https://github.com/rdt-client/rdt-client), a Real-Debrid Client Proxy for torrents. Available as [services.rdt-client](#opt-services.rdt-client.enable).
> +

This line doesn't need a separate commit, but should be squashed into the commit which introduces the nixos module.

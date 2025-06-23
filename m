From: "deng232" <deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Proxy-ns package and services.networking.proxy-ns
Date: Mon, 23 Jun 2025 02:07:38 +0000
Message-ID: <416571.rc2160597846@nixpkgs.nixlore.dev>
In-Reply-To: <416571.rc2160595131@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev> <416571.rc2160595131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571#discussion_r2160597846
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
> @@ -0,0 +1,74 @@
> [...]
> +      description = "";
> +      example = {
> +        tun_name = "default";
> +        tun_ip = "10.0.0.1/24";
> +        socks5_address = "127.0.0.1:1080";
> +        tun_ip6 = "fc00::1/7";
> +        username = "";
> +        password = "";

I don't think there is any constrain on the password and username, and the original example from the repo left empty here, thus should be no problem.

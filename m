From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Proxy-ns package and services.networking.proxy-ns
Date: Mon, 23 Jun 2025 01:50:20 +0000
Message-ID: <416571.rc2160586624@nixpkgs.nixlore.dev>
In-Reply-To: <416571.patch.755251f687d0@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev> <416571.patch.755251f687d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571#discussion_r2160586624
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +        mkdir -p $out/etc/proxy-ns
> +      '';
> +    */
> +    meta = {
> +      description = "Linux-specific command-line tool that can force any program to use your SOCKS5 proxy server.";
> +      mainProgram = "proxy-ns";
> +      homepage = "https://github.com/OkamiW/proxy-ns";
> +      license = with lib.licenses; [ gpl3Plus ];

missing maintainers

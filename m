From: "merspieler" <merspieler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Littlenavmap
Date: Wed, 17 Apr 2024 13:39:07 +0000
Message-ID: <303912.rc1568864258@nixpkgs.nixlore.dev>
In-Reply-To: <303912.rc1567565219@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev> <303912.rc1567565219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912#discussion_r1568864258
X-GitHub-Login: merspieler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atools/package.nix b/pkgs/by-name/at/atools/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/albar965/atools";
> +    description = "static library extending Qt for exception handling,
> +a log4j like logging framework, Flight Simulator related utilities like BGL reader
> +and more.";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;

yes, but how do I actually test if it works? it doesn't give me a VNC connection to actually sure it all works...

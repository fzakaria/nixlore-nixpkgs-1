From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Littlenavmap
Date: Sat, 20 Apr 2024 15:49:16 +0000
Message-ID: <303912.rc1573323583@nixpkgs.nixlore.dev>
In-Reply-To: <303912.rc1567565219@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev> <303912.rc1567565219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912#discussion_r1573323583
X-GitHub-Login: auroraanna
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

well setting it to linux prevents people on the other platforms from trying it out though and reporting if it works or not. did you test aarch64-linux e.g.?

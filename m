From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] teleport_17: 17.5.3 -> 17.5.4; teleport_16: 16.5.11 -> 16.5.13
Date: Wed, 09 Jul 2025 17:26:08 +0000
Message-ID: <423289.rc2195589936@nixpkgs.nixlore.dev>
In-Reply-To: <423289.rc2192584330@nixpkgs.nixlore.dev>
References: <423289@nixpkgs.nixlore.dev> <423289.rc2192584330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423289#discussion_r2195589936
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teleport_16/package.nix b/pkgs/by-name/te/teleport_16/package.nix
> @@ -2,9 +2,9 @@
> [...]
> -  version = "16.5.11";
> -  hash = "sha256-uLis1oRTr5J2bKaJtnVAIQ0ixYT8BYLo4jQPcdFp82s=";
> -  vendorHash = "sha256-OcVHckqxpTVz6Gaemt3+9WxBQc5D5QBxb3IMGOMq4LI=";
> -  pnpmHash = "sha256-JQca2eFxcKJDHIaheJBg93ivZU95UWMRgbcK7QE4R10=";
> +  version = "16.5.13";
> +  hash = "sha256-X9Ujgvp+2dFCoku0tjGW4W05X8QrnExFE+H1kMhf91A=";
> +  vendorHash = "sha256-0+7xbIONnZs7dPpfpHPmep+k4XxQE8TS/eKz4F5a3V0=";
> +  pnpmHash = "sha256-waBzmNs20wbuoBDObVFnJjEYs3NJ/bzQksVz7ltMD7M=";

Ping @gepird and @Scrumplex who fixed some `pnpm.fetchDeps` [reproducibility](https://github.com/NixOS/nixpkgs/pull/376474) issue earlier this year.

Edit: Ah, found #422975 now, which could hopefully fix it?

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/rl-2511: announce projected `x86_64-darwin` deprecation
Date: Tue, 10 Jun 2025 14:12:52 +0000
Message-ID: <415566.rc2138022728@nixpkgs.nixlore.dev>
In-Reply-To: <415566.rc2138006219@nixpkgs.nixlore.dev>
References: <415566@nixpkgs.nixlore.dev> <415566.rc2138006219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415566#discussion_r2138022728
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -3,6 +3,9 @@
>  ## Highlights {#sec-nixpkgs-release-25.11-highlights}
> 
> +- The `x86_64-darwin` platform will be deprecated within the next few years, in light of Apple’s announcement that macOS 26 will be the final version to support Intel Macs.
> +  Based on Apple’s security support policy and our available build and maintenance resources, we expect the first Nixpkgs release without `x86_64-darwin` support to be between 26.11 and 28.11.

Agreed that the last year of potential support here seems very unlikely to be worth the trade‐off, since we’d most likely have to hold the builders back and deal with limited ability to test things at a time when the platform will be on its last legs. Do you want me to tighten the end of the range to 27.11?

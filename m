From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/graphhopper: init module; nixos/tests/graphhopper: init tests
Date: Thu, 26 Jun 2025 17:58:43 +0000
Message-ID: <414333.rc2169611868@nixpkgs.nixlore.dev>
In-Reply-To: <414333@nixpkgs.nixlore.dev>
References: <414333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414333#discussion_r2169611868
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -22,6 +22,7 @@
> 
>  - Added `rewriteURL` attribute to the nixpkgs `config`, to allow for rewriting the URLs downloaded by `fetchurl`.
> +- Added the `services.graphhopper` module, a high-performance routing engine for OpenStreetMap and GTFS data.

This should be in `nixos/doc/manual/release-notes/rl-2511.section.md,` under the section: `## New Modules {#sec-release-25.11-new-modules}` :)

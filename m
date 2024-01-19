From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-dist: 0.5.0 -> 0.7.2
Date: Fri, 19 Jan 2024 00:14:55 +0000
Message-ID: <281911.r1830808535@nixpkgs.nixlore.dev>
In-Reply-To: <281911@nixpkgs.nixlore.dev>
References: <281911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281911#pullrequestreview-1830808535
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. Please consider adding yourself to maintainers for the package given that you work on this upstream, so that you will receive pings if something goes awry or there are updates :)

In the next release, consider adding `passthru.updateScript = nix-update-script { };`, which will make the `r-ryantm` bot submit update PRs automatically and ping you with them. Currently there is a bug in nix-update which makes it catch prerelease versions, but I have a PR pending to fix that, and after that's merged, it's worth setting up auto-update on this package by adding that line. https://github.com/Mic92/nix-update/pull/221

Edit: for more info on the auto update infrastructure see this manual section: https://nixos.org/manual/nixpkgs/unstable/#var-passthru-updateScript

Reviewed-by: lf- <lf-@users.noreply.github.com>

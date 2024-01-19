From: "mistydemeo" <mistydemeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-dist: 0.5.0 -> 0.7.2
Date: Fri, 19 Jan 2024 00:45:18 +0000
Message-ID: <281911.c1899452560@nixpkgs.nixlore.dev>
In-Reply-To: <281911@nixpkgs.nixlore.dev>
References: <281911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281911#issuecomment-1899452560
X-GitHub-Login: mistydemeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lgtm. Please consider adding yourself to maintainers for the package given that you work on this upstream, so that you will receive pings if something goes awry or there are updates :)

Sounds good - I'll do that in the next release!

> In the next release, consider adding passthru.updateScript = nix-update-script { };, which will make the r-ryantm bot submit update PRs automatically and ping you with them. Currently there is a bug in nix-update which makes it catch prerelease versions, but I have a PR pending to fix that, and after that's merged, it's worth setting up auto-update on this package by adding that line.

Interesting! Good to know, I'll do this in the next release once your fix is in.

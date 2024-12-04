From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-bin: add linux-aarch64 to mozillaPlatfoms, update.nix, and release_sources.nix
Date: Wed, 04 Dec 2024 11:32:56 +0000
Message-ID: <318937.r2478266285@nixpkgs.nixlore.dev>
In-Reply-To: <318937@nixpkgs.nixlore.dev>
References: <318937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318937#pullrequestreview-2478266285
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not totally sure of the implications of merging this, since there aren't arm64 releases for beta/esr/stable.

I think it will fail when it tries to `fetchurl { url = null; }`, but I'm not sure.

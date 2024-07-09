From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Tue, 09 Jul 2024 13:46:50 +0000
Message-ID: <325037.c2217793713@nixpkgs.nixlore.dev>
In-Reply-To: <325037@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#issuecomment-2217793713
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I've repurposed to PR to 1. vendor the upstream service and 2. use it in `systemd.packages`.

This is my first time using systemd.packages for a service however, and I am not sure how to resolve the failing test with `nix build .#nixosTests.miniflux --builders ""`. Looking at other services, most of them seem to also vendor a `<service>.socket`, which Miniflux does not. What am I missing here?

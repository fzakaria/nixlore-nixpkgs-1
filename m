From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] traefik: 3.0.4 -> 3.1.2, fix CVE-2024-45410
Date: Sat, 28 Sep 2024 12:05:51 +0000
Message-ID: <344222.c2380618243@nixpkgs.nixlore.dev>
In-Reply-To: <344222@nixpkgs.nixlore.dev>
References: <344222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344222#issuecomment-2380618243
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing v3.1.2 to v3.1.3 also confirms that removals make perfect sense https://github.com/traefik/traefik/compare/v3.1.2...v3.1.3

The bump from v3.0 to v3.1 does require minor migrations with limited scope https://doc.traefik.io/traefik/v3.1/migration/v3/#v30-to-v31, but aside from this being fine to backport since its a security release, major version bumps have in the past also been made without reservation https://github.com/NixOS/nixpkgs/pull/307794.

I think this looks solid.

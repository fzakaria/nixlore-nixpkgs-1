From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: 0.12.6 -> 0.15.0
Date: Sat, 05 Jul 2025 09:13:55 +0000
Message-ID: <407527.c3038581064@nixpkgs.nixlore.dev>
In-Reply-To: <407527@nixpkgs.nixlore.dev>
References: <407527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407527#issuecomment-3038581064
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need all versions. We only have something like 4-5 PG extensions using cargo-pgrx right now - and they all use one of the multiple pinned versions we already have. Iit's just the update script doing bad things and trying to update the latest of those pins.

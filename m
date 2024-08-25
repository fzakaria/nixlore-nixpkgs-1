From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] Heroic Games Launcher: 2.14.1 -> 2.15.1
Date: Sun, 25 Aug 2024 20:19:01 +0000
Message-ID: <337312.c2308980450@nixpkgs.nixlore.dev>
In-Reply-To: <337312@nixpkgs.nixlore.dev>
References: <337312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337312#issuecomment-2308980450
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aidalgol Do we have to use `pnpm` here? I guess it’s an upstream change? It seems like it might be quite painful to backport the machinery to 24.05. Maybe we’ll just have to leave this behind a `knownVulnerabilities` warning on 24.05, but that would be unfortunate.

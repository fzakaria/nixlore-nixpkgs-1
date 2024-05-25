From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nodePackages.pnpm: 8.15.5 -> 9.1.0
Date: Sat, 25 May 2024 11:03:50 +0000
Message-ID: <305026.c2131214501@nixpkgs.nixlore.dev>
In-Reply-To: <305026@nixpkgs.nixlore.dev>
References: <305026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305026#issuecomment-2131214501
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So should we close this PR and wait for yours to be done or should I update pnpm again, resolve the conflicts and we merge it until it's replaced with your solution?

I don't really have an ETA for the PR. Perhaps you can adopt my top-level pnpm package into this PR. That way we can have `pnpm_8` and `pnpm_9` which should help reduce breakages caused by the new major version

From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11]: pnpm_10: init at 10.0.0
Date: Wed, 15 Jan 2025 19:42:56 +0000
Message-ID: <374069.c2593792517@nixpkgs.nixlore.dev>
In-Reply-To: <374069@nixpkgs.nixlore.dev>
References: <374069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374069#issuecomment-2593792517
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we also backport pinning `pnpm` to `pnpm_9` (#374000)? If we don't do that I think there will be many failed automatic package backports.

Sure, but we would have to skip the change that switches `pnpm` to `pnpm_10`

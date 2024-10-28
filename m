From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_9: 9.12.2 -> 9.12.3
Date: Mon, 28 Oct 2024 08:34:05 +0000
Message-ID: <351836.c2440870090@nixpkgs.nixlore.dev>
In-Reply-To: <351836@nixpkgs.nixlore.dev>
References: <351836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351836#issuecomment-2440870090
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll start nixpkgs-review on this about 5 hours later.
Edit: it takes a long time because nodejs needs to be rebuilt due to an unrelated merge.

pnpm 10 is coming soon, we already have an alpha release: https://github.com/pnpm/pnpm/releases/tag/v10.0.0-alpha.0. It will change `pnpm.fetchDeps` hashes as the store layout is different.
I think we can wait for a stable release with packaging unless some people want to use it earlier.

Also I'll look into bumping pnpm 8 to 9/10 after the nixpkgs release cycle and dropping 8 if it's not required by any package.

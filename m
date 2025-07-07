From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Mon, 07 Jul 2025 23:06:30 +0000
Message-ID: <422975.c3046750657@nixpkgs.nixlore.dev>
In-Reply-To: <422975@nixpkgs.nixlore.dev>
References: <422975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422975#issuecomment-3046750657
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to also version `configHook`? From the original issue I heard this is working fine for people. I'm just afraid in the future the `configHook` will only be compatible with a `fetcherVersion <= x` `fetchDeps`  and we'd need a new version of `configHook`. And that that point it would be easier to keep them on the same version, what do you think @Scrumplex ?

(I'm still a bit short on time to do proper research)

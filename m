From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.27.2 -> 0.28.2
Date: Sun, 02 Nov 2025 19:58:29 +0000
Message-ID: <423375.c3478230001@nixpkgs.nixlore.dev>
In-Reply-To: <423375@nixpkgs.nixlore.dev>
References: <423375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423375#issuecomment-3478230001
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delays. Yeah, I think we'll need to have a pinned copy since it's got renewed usage in deno.
Technically we only manage to use our esbuild in the tests. I tried to make it always use our build but something breaks.

I'll put up a PR with just the pin for the tests, then a separate PR to actually fix stuff later

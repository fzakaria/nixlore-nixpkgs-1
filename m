From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.7.16 -> 0.7.17
Date: Mon, 30 Jun 2025 01:48:51 +0000
Message-ID: <421016.c3017484673@nixpkgs.nixlore.dev>
In-Reply-To: <421016@nixpkgs.nixlore.dev>
References: <421016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421016#issuecomment-3017484673
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Prince213 do we want to backport every version until uv 0.8.0? It would probably be easier to wait until then.

We probably don't want to delay updates that are acceptable for releases, and since backports are automated this shouldn't be a big problem.  We'll stop backporting at 0.8.0 (which will contain breaking changes).

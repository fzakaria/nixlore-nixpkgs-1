From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Wed, 16 Apr 2025 08:17:52 +0000
Message-ID: <376299.c2808778401@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-2808778401
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any progress? I'm really looking forward to this.

Unfortunately we are waiting for https://github.com/oven-sh/bun/issues/7956 to be implemented in bun

> [oven-sh/bun#7956 (comment)](https://github.com/oven-sh/bun/issues/7956#issuecomment-2750412274) I mean there is this cursed workaround idk if it would work tho :P

It's not a permanent solution tho I feel like an `--offline` flag should be implemented.

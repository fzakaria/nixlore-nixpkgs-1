From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Sat, 27 Jan 2024 23:11:51 +0000
Message-ID: <282148.c1913363095@nixpkgs.nixlore.dev>
In-Reply-To: <282148@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#issuecomment-1913363095
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kirillrdy Hmm. That's a problem...
> Is it better to have the older version that uses the other build method and keep working on this until we can be sure that it is reproducable?

I've tried  `nix-build -A ibus-engines.mozc.deps --check` several times and hash is stable for now, it would be good if we had a copy of old deps derivation so that we could see what changed

> Is it better to have the older version that uses the other build method and keep working on this until we can be sure that it is reproducable?

I'll leave it up-to you to decide, we will have to update to newer version sooner or later and gyp builds are no longer supported

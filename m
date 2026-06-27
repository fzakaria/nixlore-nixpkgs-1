From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evalModules: Imports dont work in types.submodule
Date: Sat, 27 Jun 2026 14:46:27 +0000
Message-ID: <377575.c4818505961@nixpkgs.nixlore.dev>
In-Reply-To: <377575@nixpkgs.nixlore.dev>
References: <377575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377575#issuecomment-4818505961
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues describe the problem in different way, but they share a root cause.

"Just fixing" the root cause is far too breaking, so I think the only way we can solve this is by creating replacements. We shouldn't be doing that lightly, because we'll run out of names, so I've been thinking about bundling them into a new scheme of primitives that have more consistent naming and behavior:

- See #536060

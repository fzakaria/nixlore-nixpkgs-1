From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: make patches unconditional
Date: Mon, 21 Oct 2024 19:03:26 +0000
Message-ID: <350297.c2427497093@nixpkgs.nixlore.dev>
In-Reply-To: <350297@nixpkgs.nixlore.dev>
References: <350297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350297#issuecomment-2427497093
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *think* it’s okay for bootstrapping to do it, although I never worked out exactly why, just saw it being done elsewhere and that it’s apparently fine. I could be wrong though. I guess I feel like applying the patch unconditionally but only actually having it do anything conditionally isn’t ideal, though it should still have marginally better anti‐bitrot properties than the status quo.

Personally I want us to autoreconf all the things all the time, so I’m biased to doing it if it’s possible. But if it’s not then yeah I guess the current state of the PR is the best we can do under the circumstances. (But I must lodge despair into the aether that generated autoconf output is a bootstrapping problem by itself!)

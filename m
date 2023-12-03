From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc-wasm32: merge into rustc
Date: Sun, 03 Dec 2023 23:07:08 +0000
Message-ID: <271494.r1761391476@nixpkgs.nixlore.dev>
In-Reply-To: <271494@nixpkgs.nixlore.dev>
References: <271494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271494#pullrequestreview-1761391476
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I didn't notice that you were targeting staging. I cherry-picked this PR on master and it works for `pagefind` and `lldap` on x86_64. Took a while to build on my strained cluster

EDIT: `polkadot` builds as well

> As an aside, it's a lot more helpful to post text than a screenshot.

Sorry about that, lxterminal wouldn't let me select text while `nixpkgs-review/nom` was moving the cursor around. I should switch to a different terminal emulator

Reviewed-by: pbsds <pbsds@users.noreply.github.com>

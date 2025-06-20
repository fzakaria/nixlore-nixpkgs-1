From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "treewide: passthru outputBin as `bin`"
Date: Fri, 20 Jun 2025 12:12:18 +0000
Message-ID: <418419.c2991309587@nixpkgs.nixlore.dev>
In-Reply-To: <418419@nixpkgs.nixlore.dev>
References: <418419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418419#issuecomment-2991309587
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval technically passed, but is waiting on... the eval run to finish on the **target** branch. This will never happen, because Eval is broken there.

This is an interesting case that we need to consider before enabling required status checks.

Will merge now to unbreak.

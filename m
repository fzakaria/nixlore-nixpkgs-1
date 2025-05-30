From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.11] perl: apply patch for CVE-2025-40909
Date: Fri, 30 May 2025 10:59:54 +0000
Message-ID: <412295.c2922034301@nixpkgs.nixlore.dev>
In-Reply-To: <412295@nixpkgs.nixlore.dev>
References: <412295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412295#issuecomment-2922034301
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also tried a restart, but didn't fix that one. I guess this is because the original PR targeted `staging`, not `master`. IMO `staging` and `staging-next` are also valid sources for backports to stable `staging`

Yes, this was my bad. I accidentally removed `staging` while adding `haskell-updates` and `python-updates` as valid branches. I have a fix in my patch series at #412068 already.

Edit: Although staging-next was never in there. Maybe we should add that, too...

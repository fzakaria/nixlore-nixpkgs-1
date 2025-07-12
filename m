From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR-based workflow for periodic merges
Date: Sat, 12 Jul 2025 07:47:20 +0000
Message-ID: <424345.c3064898447@nixpkgs.nixlore.dev>
In-Reply-To: <424345@nixpkgs.nixlore.dev>
References: <424345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-3064898447
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After thinking about this some more, I actually feel like a PR workflow for merges would make a lot of sense, contrary to what you said in the other issue, and it would also help with this.

Yeah I mostly said that because I *assumed* a proposal would not be taken well, because it could induce more work. But if others agree that, if this is implemented well, it could actually *save* work, then I think a PR workflow would be great, because it has a ripple-effect: Once we can enable all the required status checks / required PRs / potentially merge queues for all the staging branches, the staging people will also have to deal with fewer broken PR merges *into* their branches from others.

WDYT, @K900 @mweinelt about @emilazy's comment above?

From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Get GHC 9.8 working on M3 macs
Date: Tue, 19 Mar 2024 13:49:16 +0000
Message-ID: <296909.c2007231623@nixpkgs.nixlore.dev>
In-Reply-To: <296909@nixpkgs.nixlore.dev>
References: <296909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296909#issuecomment-2007231623
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not simply update the 9.6.3 binary to 9.6.4?

I tried this initially (that's why the branch of this PR is named this way). It compiled but the resulting GHC binary couldn't successfully link any haskell program.

> but I doubt we want to use a non-binary distribution for bootstrapping on darwin

I agree, but it's better than no GHC 9.8 at all

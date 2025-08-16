From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Sat, 16 Aug 2025 21:46:39 +0000
Message-ID: <419255.c3193924441@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3193924441
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since the PR descriptions says "this is in ready to merge state"

It says "ready for review", not merge.

In fact I plan to take out a little bit of code in the fetcher again as i mentioned in a previous comment, probably next week.

> could you give another simple overview of the final architecture

The two markdown files that I linked in the description try to do that. One explains the architecture and its reasoning. One explains the features that the fetcher has and doesn't have, the technical details of the deno dependency system.

I can try to rewrite them if they are not up to your standard.

> maybe we decide to split this into sub-prs so its easier for us to review?

I don't see how, but I'm open to be suprised.

You can split out the documentation, sure.

But it doesn't really make sense to split the code into pieces, since the build helper simply needs all the pieces to function. Also then you would need to write new tests for the pieces individually. Currently there are only e2e tests.

From: "konst-aa" <konst-aa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Thu, 15 Feb 2024 03:42:30 +0000
Message-ID: <288691.c1945316252@nixpkgs.nixlore.dev>
In-Reply-To: <288691@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#issuecomment-1945316252
X-GitHub-Login: konst-aa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for replying so fast!

> I have found that the url, that Akku update uses to pull the index is just https://archive.akkuscm.org/archive/Akku-index.scm . 

Right, that makes a lot of sense :exploding_head:. I tried looking for a repo with all the source code but was unsuccessful. It turns out the answer was even more simple.

> A rewrite of the python script into a scheme script would be the most important issue.

Oh, for sure, especially now that I know `index.scm` exists. I've got quite a bit going on with work and school this week, but I think I can do the rewrite + documentation + advanced testing by the end of the week.

> At the end, one test would be great where some package pulls in at least one dependency. Just to verify the basic functionality.

Some packages have built-in tests, and some of those have dependencies. By refactoring the derivation for `akkuPackages` to run tests if they exist, we can test more than basic functionality. Is it OK to just rely on that, or should there be an official test?

> A possible usage of these packages from chicken would also be great, but we can leave that up for later. And it also deserves a release note, once we are done.

Yeah, both akkuPackages and akkuEggs (in a separate PR) should get release notes. Also, I'd love to implement `akkuEggs` once this gets merged, if you don't mind.

> And you can also add me as a maintainer here.

I'd like to add myself as a maintainer as well, then. @marsam, would you be okay with this?

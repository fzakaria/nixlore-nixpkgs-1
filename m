From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: Fix AVIF/HEIC support
Date: Sat, 14 Sep 2024 23:24:18 +0000
Message-ID: <341914.c2351215746@nixpkgs.nixlore.dev>
In-Reply-To: <341914@nixpkgs.nixlore.dev>
References: <341914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341914#issuecomment-2351215746
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we can use this PR to also enable support for HEIC files by adding `libde265` and `x265` to `buildInputs`.
> 
> Additionally, it would be great if you could rebase your PR on a recent revision of `master` to ease reviewing this locally, as this branch is currently about 60000 commits behind 👀

Apologies, even for a small change like that I should have rebased! 

Also, I tested against `sample1.heic` at https://filesampleshub.com/download/image/heic/sample1.heic, and it seems to work for `heic` files as well even without those, but perhaps they should be added anyway?

> I wasn't able to make this work.

That is actually the exact same image I tried using. I my case it worked fine, but more to your point about rebasing, I tried building it again on top of the master and now it indeed no longer works for both AVIF & HEIC.

Nothing changed on `.../gimp/default.nix` between those 60000 commits (outside `meta.description`), so I am not sure what the problem is.

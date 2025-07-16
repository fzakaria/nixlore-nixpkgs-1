From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Wed, 16 Jul 2025 15:24:44 +0000
Message-ID: <425516.c3079134597@nixpkgs.nixlore.dev>
In-Reply-To: <425516@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#issuecomment-3079134597
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> one big problem of this template is that it is already way too long.

I agree! I'd like to cut down the template as well, but I think that's something that should come in a separate PR. Nixpkgs is where bikeshedding festers, which prevents a lot of excellent changes from being merged.

My goal with this PR was not to REMOVE anything from the template. but instead tell new contributors "hey, you probably only need to care about this stuff". Most PRs are just adding/bumping a package - and all the stuff about modules, tests, and release notes doesn't apply. Should we think about maybe moving those "advanced" checkboxes to other contributing docs? Definitely! But that's a bikeshedder's paradise, and I don't consider it within the scope of this PR.

TLDR: even though this does increase the length of the template, I think it's balanced out by the fact that the new stuff tells contributors to skip over stuff that doesn't apply to them. The important checkboxes are now all together - which makes the contributor more likely to actually look at them.

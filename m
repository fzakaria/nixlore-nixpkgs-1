From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum: add fof extensions
Date: Wed, 28 Aug 2024 07:05:23 +0000
Message-ID: <336044.c2314484449@nixpkgs.nixlore.dev>
In-Reply-To: <336044@nixpkgs.nixlore.dev>
References: <336044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336044#issuecomment-2314484449
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: from me. (Though I am not really a stakeholder here.)

This will make setups that need these three extensions easier at the cost of making it harder if you need any other extension (which I think most flarum installations will need eventually). To install other extensions, you would need to create a similar patch against flarum/flarum with this patch applied, rather than just against flarum/flarum.

It might be possible to find a sufficiently wide set of popular extensions that could be installed by default to satisfy most use cases, which would outweigh that cost. But I think, then, it would be almost infeasible for maintainers to review them sufficiently. And, with increased number of third-party extensions, the expected delay between the release of a new flarum version and all extensions being updated for compatibility will increase multiplicatively.

The issue with installation of extensions is also why I did not contribute my Flarum package to Nixpkgs in the first place.

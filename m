From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] appimageTools.wrapAppImage: remove version from `pname`
Date: Wed, 24 Apr 2024 12:34:11 +0000
Message-ID: <271071.r2019732986@nixpkgs.nixlore.dev>
In-Reply-To: <271071@nixpkgs.nixlore.dev>
References: <271071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271071#pullrequestreview-2019732986
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> All commits that touch the same attrpath have already been squashed.

You didn't have to go quite that far; my concern was only that a significant portion of code was added and then removed again.

There's likely one or two packages that were missed but that's okay when we're touching hundreds of packages.

One thing I just remembered is that this is a breaking change. You should probably add a release note for that.

The `doc/build-helpers/special/fhs-environments.section.md` should also be updated to reflect the new arguments that should be used.

I'd then also like to see a final nixpkgs-review. You still have the sources local, right?

Diff LGTM.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pnpm.fetchDeps: init
Date: Mon, 03 Jun 2024 09:16:12 +0000
Message-ID: <290715.c2144697364@nixpkgs.nixlore.dev>
In-Reply-To: <290715@nixpkgs.nixlore.dev>
References: <290715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290715#issuecomment-2144697364
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to get workspaces working, but I don't think there is an optimal way to do it, so it would require some discussion.

OK. Then let's put a sentence about this in the docs, and wait for others to give their final reviews.

> I would love to get some more reviews, though!

A review from @dbaynard about the experience of the `nix run .#<package>.pnpmDeps.serve` interface would be nice.

> It's always easier to change things in a PR than in `master`, so I'd like to have some feedback for my decisions, like the versioned packages.

I agree. If I remember correctly, @pluiedev, @uncenter, @gepbird, @wegank and @getchoo have expressed their opinion before about the previous attribute names, so it'd be nice to get a :+1: from theme on the current naming of `pnpm_{8,9}`.

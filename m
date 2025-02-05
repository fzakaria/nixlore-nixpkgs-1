From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-discord: init
Date: Wed, 05 Feb 2025 03:08:48 +0000
Message-ID: <355025.c2635603365@nixpkgs.nixlore.dev>
In-Reply-To: <355025@nixpkgs.nixlore.dev>
References: <355025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355025#issuecomment-2635603365
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was already a PR setup for this, but it looks like it's gone stale: #284421.

I'd normally prioritize the PR that was opened first, but if I don't hear anything back from the original author within a week, I'll go with this instead.

Before merging this though, I think it'd be useful to include a test like #284421 does. It looks like you could just copy that test into this PR.

If you do copy the test, please make sure to include `Co-authored-by: Robin <robin@robin.town>` in your commit message. See https://docs.github.com/en/pull-requests/committing-changes-to-your-project/creating-and-editing-commits/creating-a-commit-with-multiple-authors#creating-co-authored-commits-on-github.

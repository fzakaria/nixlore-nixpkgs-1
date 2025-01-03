From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] empty-epsilon: 2024.08.09 -> 2024.12.08
Date: Fri, 03 Jan 2025 23:39:51 +0000
Message-ID: <370688.c2569937127@nixpkgs.nixlore.dev>
In-Reply-To: <370688@nixpkgs.nixlore.dev>
References: <370688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370688#issuecomment-2569937127
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this right now? I think I know now what I did wrong previously.

The commit message and PR title were wrong (and still were wrong btw. no "from"). Additionally, there was a merge from master in the previous PR. You can edit the PR, rebase onto master and force-push to your branch to update the PR instead of closing and opening a new one.

> I just wondered whether basis_universal should be updated as the current version used here is more than 3 years old.

1.16+ seems to be incompatible with EE. I've updated to the `1.15_final` tag.

I've also updated the fetchers to use the `tag` attribute (not your fault, this parameter was recently added), fixed the commit message and foce-pushed to your branch.

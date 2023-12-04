From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] 23.11 release notes: editing updates
Date: Mon, 04 Dec 2023 16:19:03 +0000
Message-ID: <270967.c1838987419@nixpkgs.nixlore.dev>
In-Reply-To: <270967@nixpkgs.nixlore.dev>
References: <270967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270967#issuecomment-1838987419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was not very smart to trim the line lengths of the changelog because now we have a shit ton of merge conflict for no reason.

Also this should have been done in a separate commit. Now no one knows if not a mistake in some line was done or something was deleted by accident. The release before this, that happened and some lines were just forgotten in the merge conflicts.

In addition to that line length does not matter for the final output of markdown and there are certain ppeople (like me) which have a pretty hard time to understand what is written in a sentence when it is split over 5 lines. So I usually need to undo the short line formatting otherwise I have a pretty hard time to understand what is actually written.

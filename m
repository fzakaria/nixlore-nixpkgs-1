From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Thu, 07 Dec 2023 02:27:45 +0000
Message-ID: <269356.c1844109311@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1844109311
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw this PR has gotten bigger in scope now (also adding a general CI task specification), which makes reviewing and merging this even harder. Generally I'd really prefer to keep PRs as small as possible.

Yeah, you're right.  I ~will roll~ have rolled this back to where it was before I added the top-level directory.

I still want to do that, but it belongs in its own PR.  Unfortunately it's looking like I won't be able to get to that until at least February.  Tracking issue for when I can:

- https://github.com/NixOS/nixpkgs/issues/272591

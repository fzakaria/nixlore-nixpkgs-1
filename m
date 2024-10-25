From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4{,d,v}: upgrade, use GitHub as a mirror
Date: Fri, 25 Oct 2024 23:38:16 +0000
Message-ID: <350557.c2439044491@nixpkgs.nixlore.dev>
In-Reply-To: <350557@nixpkgs.nixlore.dev>
References: <350557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350557#issuecomment-2439044491
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only just realised now that https://web.archive.org/save is still down.  I had assumed that since the old archives were still available, we'd be able to do the upgrade through them.

Given that, I can see the argument for using something else as a stopgap.  If we do want to go with ahead with a mirror, what I'd probably do is make a simple script that pulls the hashes from upstream, which would allow reviewers to quickly check the hashes in any future upgrades.

These upgrades are not urgent for me, so I'll defer to you on how to proceed.  We can always wait to see what happens with upstream and/or archive.org.

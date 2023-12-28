From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Thu, 28 Dec 2023 22:21:09 +0000
Message-ID: <276997.c1871560138@nixpkgs.nixlore.dev>
In-Reply-To: <276997@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#issuecomment-1871560138
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the fomer, this is very weird, not sure why it caused conflicts for you. My doubt is why you returned 20 commits while the PR has 9 in total. For the latter, yes, you need to squash them into a single commit.

I returned 20 commits because I noted the latest commits came from the fork synced with the main repository (even if I got this conflict issue even before the sync), but now I reset to the commit before the fork synced. Also trying to squash them I'm getting the same hundreds conflicts to solve. Should I close this PR and open a new one by submitting one single commit for the package.nix and one for the maintainer?

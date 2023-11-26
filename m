From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gevent: 22.10.2 -> 23.9.1
Date: Sun, 26 Nov 2023 10:34:50 +0000
Message-ID: <270019.c1826746963@nixpkgs.nixlore.dev>
In-Reply-To: <270019@nixpkgs.nixlore.dev>
References: <270019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270019#issuecomment-1826746963
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this targeting staging-next instead of staging?

https://nixos.org/manual/nixpkgs/stable/#submitting-changes-staging-next-branch says `It must only see non-breaking commits that are fixing issues blocking it from being merged into the master branch.`

Since this is a major version bump, my main concern is the *introduction of* build breakage. Re-target branch?

From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptpad: fix broken symlink that renders cryptpad unusable
Date: Wed, 28 May 2025 03:20:44 +0000
Message-ID: <410514.c2914770699@nixpkgs.nixlore.dev>
In-Reply-To: <410514@nixpkgs.nixlore.dev>
References: <410514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410514#issuecomment-2914770699
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'll try on a slower machine and bump the PR with a longer timeout for the sheets page rendering, the title changes once onlyoffice loaded but if this times out there is no way to know if it was just slow or if something prevented rendering :/

It passes in 13s on a slower machine here... I've bumped the timeout drastically (to 60s) and added a print to say how long this part of the test takes for debugging this later

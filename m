From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.astropy: apply patch removing the usage of polyfill.io
Date: Mon, 01 Jul 2024 05:56:51 +0000
Message-ID: <323658.c2199298647@nixpkgs.nixlore.dev>
In-Reply-To: <323658@nixpkgs.nixlore.dev>
References: <323658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323658#issuecomment-2199298647
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aish I didn't mean to push that test change :/, it was also part of my a bit careless `git cherry-pick`. The original author of this commit stated that the test was flaky, like a few more others, but I wanted to test that out here. In general the flaky tests might not be flaky anymore, and we might be able to remove more of them, but that will take time, and can be done in a PR against `master` if someone really cares.

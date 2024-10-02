From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 - Feature Freeze & Release Blockers
Date: Wed, 02 Oct 2024 23:02:46 +0000
Message-ID: <344920.c2389914480@nixpkgs.nixlore.dev>
In-Reply-To: <344920@nixpkgs.nixlore.dev>
References: <344920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344920#issuecomment-2389914480
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No ACME blockers, but we do have some PRs related to the test suite. To get [pebble up to 2.6.0](https://github.com/NixOS/nixpkgs/pull/331721) we needed to [change some of the assertions](https://github.com/NixOS/nixpkgs/pull/331721). I also have an open change which hopefully [makes the tests less flaky](https://github.com/NixOS/nixpkgs/pull/250260)

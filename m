From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] xdg-user-dirs: fix darwin builds
Date: Mon, 12 Feb 2024 15:10:59 +0000
Message-ID: <288125.c1938862450@nixpkgs.nixlore.dev>
In-Reply-To: <288125@nixpkgs.nixlore.dev>
References: <288125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288125#issuecomment-1938862450
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the motivation to have this PRs merge-base be `staging` rather than `master`? Given that the recent changes to xdg-utils that introduced xdg-user-dirs as a dependency happened on `master` I see some sense in applying the changes proposed in this PR also to `master`.

I targeted staging without much thought since, contrary to what you say, #285233 targeted staging-next. I can retarget in a bit.

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.codecov: drop
Date: Fri, 25 Oct 2024 16:38:15 +0000
Message-ID: <350862.c2438287421@nixpkgs.nixlore.dev>
In-Reply-To: <350862@nixpkgs.nixlore.dev>
References: <350862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350862#issuecomment-2438287421
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You’ll need to wait until approximately November 14; the reason the freeze ends earlier on `staging{,-next}` is just because those branches won’t get merged until after the branch‐off happens. You can apply the [shiny new label](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%222.status%3A+wait+for+branch%E2%80%90off%22) to PRs that are waiting for that to happen (and preferably mark them as drafts to avoid accidental merges).

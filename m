From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.05] python3Packages.watchdog: remove ineffective test deselection and use `disabledTestPaths` for remaining test deselection
Date: Thu, 17 Jul 2025 07:30:06 +0000
Message-ID: <424888.r3028264314@nixpkgs.nixlore.dev>
In-Reply-To: <424888@nixpkgs.nixlore.dev>
References: <424888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424888#pullrequestreview-3028264314
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After cherry-picking the commits to `release-25.05` (for less rebuild), all `python3{10,11,12,13}Packages.watchdog` build successfully.

Considering that the OfBorg build tests show that it builds on the `staging-25.05` branch on three major platforms, it should be good to go.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>

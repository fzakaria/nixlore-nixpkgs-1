From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.gflanguages: 0.5.13 -> 5.0.4"
Date: Sun, 31 Mar 2024 03:04:05 +0000
Message-ID: <300144.c2028537617@nixpkgs.nixlore.dev>
In-Reply-To: <300144@nixpkgs.nixlore.dev>
References: <300144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300144#issuecomment-2028537617
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full set of fixes for fontbakery's dependency chain are in PR #300400, including this revert, plus a fresh update of gflanguages to 0.5.17 (the real latest upstream release).

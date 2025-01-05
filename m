From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: add swapfile to tackle recent borderline OOM
Date: Sun, 05 Jan 2025 20:14:14 +0000
Message-ID: <371203.c2571738824@nixpkgs.nixlore.dev>
In-Reply-To: <371203@nixpkgs.nixlore.dev>
References: <371203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371203#issuecomment-2571738824
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to recent issues where eval failing due to out of memory [#355847 (comment)](https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2566688172) [#355847 (comment)](https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2559907806) [#355847 (comment)](https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2543915995)

Note that 2 of the 3 links / comments are not really relevant OOM cases. One of them was not OOM at all and mine was a broken PR, causing **huge** memory usage, not related to the CI job.

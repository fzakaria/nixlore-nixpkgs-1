From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [23.11] nextcloud28: 28.0.5 -> 28.0.6, nextcloud29: 29.0.0 -> 29.0.1
Date: Mon, 27 May 2024 10:36:16 +0000
Message-ID: <315045.c2133187529@nixpkgs.nixlore.dev>
In-Reply-To: <315045@nixpkgs.nixlore.dev>
References: <315045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315045#issuecomment-2133187529
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Assume the discrepancy in the check-cherry-pick CI is just because [3823b98](https://github.com/NixOS/nixpkgs/commit/3823b98cb5e610fcf16a1ed18addd935c7bff5fe) didn't get backported

A `git blame` points at 3823b98cb5e610fcf16a1ed18addd935c7bff5fe which was never backported. There was a conflict I resolved, that's what the cherry-pick discrepancy shows.

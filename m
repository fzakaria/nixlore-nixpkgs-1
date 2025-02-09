From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] floorp: 11.22.0 -> 11.23.0
Date: Sun, 09 Feb 2025 16:50:00 +0000
Message-ID: <380407.c2646400359@nixpkgs.nixlore.dev>
In-Reply-To: <380407@nixpkgs.nixlore.dev>
References: <380407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380407#issuecomment-2646400359
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-linux build failure (ofborg) should be checked

It's an OOM kill, probably due to LTO/PGO. 
But probably not good to block a security release on this issue?

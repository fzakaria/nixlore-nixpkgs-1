From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: add libmpg123 to the environment
Date: Fri, 11 Oct 2024 01:32:17 +0000
Message-ID: <347824.r2361746574@nixpkgs.nixlore.dev>
In-Reply-To: <347824@nixpkgs.nixlore.dev>
References: <347824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347824#pullrequestreview-2361746574
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't object to merging this PR, since the ship has already sailed with including non-standard packages by default, but I would prefer a better long-term solution.

I don't think we should have _any_ packages not in the excludelist, since anything not in that list _should_ be bundled in the appimage by upstream.

https://github.com/NixOS/nixpkgs/pull/258852#issuecomment-2193687035 seems like an interesting solution, requiring some manual input from users but perhaps the best approach long-term.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>

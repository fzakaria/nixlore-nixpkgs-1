From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.watchdog: fix build
Date: Fri, 21 Mar 2025 09:51:08 +0000
Message-ID: <391331.c2742859974@nixpkgs.nixlore.dev>
In-Reply-To: <391331@nixpkgs.nixlore.dev>
References: <391331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391331#issuecomment-2742859974
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I do, yes.

I pushed a new commit raising `ulimit -n` to 2x of what that test needs, similar to what @FliegendeWurst suggested, and it now passes.

From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Yuzu: create multiplayer service module
Date: Wed, 28 Feb 2024 17:43:35 +0000
Message-ID: <280731.c1969515549@nixpkgs.nixlore.dev>
In-Reply-To: <280731@nixpkgs.nixlore.dev>
References: <280731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280731#issuecomment-1969515549
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using both `Environment` and `EnvironmentFile` before this commit: https://github.com/PaulGrandperrin/nix-systems/commit/2cb5f2eba5cd7f29eaa7f8d3fe3daee663f24f43

I didn't write in the commit msg what was broken with that unfortunately.
I remember I had to solve issues with whitespaces in values and the order of overriding between values from secrets and values from the nix conf... but maybe it was something else entirely.

I'll have to try again this code to see the issue.

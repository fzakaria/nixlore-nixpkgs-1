From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.45.2 -> 0.45.3
Date: Sun, 09 Mar 2025 10:35:13 +0000
Message-ID: <388401.r2669388290@nixpkgs.nixlore.dev>
In-Reply-To: <388401@nixpkgs.nixlore.dev>
References: <388401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388401#pullrequestreview-2669388290
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for the PR! But next time, please, check if there isn't an open PR already, so you don't end up doing needless work. This update is already covered by #384248.

@Adda0 is correct with regards to the dependencies. I see you've picked the same `l10n-anytype-ts` commit as me (last before tagged `anytype-ts` release). I use the same strategy for the other dependencies, except just focusing on tagged releases. The heuristic is pretty much "what could have upstream realistically used to build the binaries at the time of release".

Since you already went through the trouble of updating the Cargo lockfile (didn't check how that looks yet) and all the dependencies, I suggest leaving this a draft and making this a -> 0.46.0 PR. Feels like 0.46 should release any time now, and with a bit of luck at least `tantivy-go` won't get another release by then.

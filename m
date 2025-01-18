From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sat, 18 Jan 2025 21:11:38 +0000
Message-ID: <359984.c2599963877@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#issuecomment-2599963877
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `makeScope` is already a useful change on its own. [...] So I think it's a good idea to start out with more constraints and loosen them as necessary :)

That's fair.  In general I'm not keen on “hard-coding” behaviours like that without any way to pass a different one, but I guess it does cover the majority of usecases.
In any case, the fully-generic implementation will remain in the PR's history anyhow[^1] if the need occurs.

[^1]: Assuming GitHub never garbage-collects commits (from the actual git repos) which are linked-to by the PR UI... which I have no idea about  :sweat_smile:
I guess I ought to tag that locally in case I need it.

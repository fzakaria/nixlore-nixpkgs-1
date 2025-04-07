From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `rev` with `tag`
Date: Mon, 07 Apr 2025 21:27:28 +0000
Message-ID: <396749.c2784666795@nixpkgs.nixlore.dev>
In-Reply-To: <396749@nixpkgs.nixlore.dev>
References: <396749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396749#issuecomment-2784666795
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol Thanks for this! I have a few questions, though:

1. How did you generate these changes? It would be useful if you provided the commands/scripts you used to do it, so that anyone can verify the changes based on the parent.
2. What heuristic did you use to ensure that `rev = "<commit hash>"` instances weren't changed? It looks like you did a pretty good job (I can't find any wrong changes), but it would be appreciated if you could clarify. My current guess is you just `s/rev = ("v${version}"|version)/tag = ...`.

Also: I don't think it was the best idea to self-merge this massive change after mere hours (where these sorts of questions could be asked), without any other committer reviewing it, nor even a heads up on Matrix. *Please* try to do better next time. :(

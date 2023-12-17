From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrtool: 0.8.5 -> 0.10.0
Date: Sun, 17 Dec 2023 21:48:13 +0000
Message-ID: <274806.c1859294206@nixpkgs.nixlore.dev>
In-Reply-To: <274806@nixpkgs.nixlore.dev>
References: <274806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274806#issuecomment-1859294206
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> version will be changed during next version update, and it will always be changed everywhere that's why it makes sense for it to be a variable.

`version` will always be changed, but it's also coincidental -- and more likely to change -- in its use in the `rev` parameter. @sorairolake happens to tag releases in this pattern. If they switched to `release-<version>` next release, or skip the `v` prefix -- just as in the case with the fork! -- the pattern would need to be changed.  And they're well within their rights to make such a change!

It seems fair to me to encode the current name and structure.

As the "maintainer" of this module, this back-and-forth (which happened on the last one!) makes me regret not taking a harder line that I'm going to just copy the tag that's on GitHub and be done, rather than "reverting" to either the `rec` version or making a `let` version that unites the `rev` argument and the `version` argument.

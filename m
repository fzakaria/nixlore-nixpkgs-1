From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsnes: amend fortify3 patch and fix initialization
Date: Thu, 02 Nov 2023 18:46:58 +0000
Message-ID: <265039.c1791342356@nixpkgs.nixlore.dev>
In-Reply-To: <265039@nixpkgs.nixlore.dev>
References: <265039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265039#issuecomment-1791342356
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is customary to do if the package maintainer is unresponsive? Wait a week? And would such a custom change during ZHF?

That's a great question! I don't think there is a strong consensus on that. Or even on what the maintainer's responsibilities exactly are.

 My personal thoughts: I think the default maintainer's timeout of 1-2 weeks is very reasonable whether it's ZHF time or not. Gentoo has a similar guideline for non-maintainer commits.

Over time you might notice that some people don't review PRs for packages they maintain at all and you might want to expedite the changes for their packages. Ideally such defunct maintainer entries should be removed by maintainers themselves. In practice it's rarely done.

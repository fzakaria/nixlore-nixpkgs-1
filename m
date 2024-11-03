From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick: include configure.xml (#353169)
Date: Sun, 03 Nov 2024 14:28:09 +0000
Message-ID: <353197.c2453447429@nixpkgs.nixlore.dev>
In-Reply-To: <353197@nixpkgs.nixlore.dev>
References: <353197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353197#issuecomment-2453447429
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume your concern is because the other outputs can be removed, e.g. garbage collected

No, `dev` can't he garbage collected if `out` references it, unless the latter is garbage collected as well.
But the real problem is that installing imagemagick should be possible without downloading `dev`.

> What if we remove the paths from the report?

Even so, there is no reason to assume the remaining information is correct for our build. In particular, I assume the output should be different for the small and big variants.

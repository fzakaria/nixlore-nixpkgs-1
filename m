From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpvScripts: Add generic tests to all drvs
Date: Tue, 12 Dec 2023 10:34:32 +0000
Message-ID: <272088.c1851769985@nixpkgs.nixlore.dev>
In-Reply-To: <272088@nixpkgs.nixlore.dev>
References: <272088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088#issuecomment-1851769985
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a bunch for the review, @pbsds !

> There are 3 failures, but i suppose those are to be fixup in follow-up PRs?

Sorry, I got distracted by the test failure in `thumbnail` which I can't find a satisfying fix for, and forgot about they other 2 (which are much easier) ; those are now fixed.

Not sure what to do about `thumbnail`, given that I don't think `scriptName` is supposed to accept a glob pattern in the first place; ideally, upstream would rework their script so it is packaged as a single file or directory, but...
In either case, that seems out-of-scope for this PR  :sweat_smile:

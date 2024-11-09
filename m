From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.keep: refactor
Date: Sat, 09 Nov 2024 22:10:55 +0000
Message-ID: <354697.c2466478432@nixpkgs.nixlore.dev>
In-Reply-To: <354697@nixpkgs.nixlore.dev>
References: <354697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354697#issuecomment-2466478432
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The full commit message is and is mentioning that it fixes the build.

I know - but imho the "fix" overrules the "refactor" and should be in the subject line.

Even better would be to clearly split the "refactor" from the "fix" in two separate commits. That makes it much easier to understand which change belongs to what. It's much easier to review a refactor, when you know that the sum of changes here is expected to have the same result. And it's much easier to review a fix, when you know that all changes in that commit are required to fix it.

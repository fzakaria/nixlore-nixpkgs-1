From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Fri, 02 Aug 2024 01:54:24 +0000
Message-ID: <330589.c2264346958@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2264346958
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this PR has been open for 4 days, I am going to merge it as is in 3 days if no new discussions are made. If you want to review this but do not have time within three days, please let me know and I will wait for you.

I don't feel comfortable taking on the complexity of `extendDerivation` & friends vendored into Emacs lib.
I see https://github.com/NixOS/nixpkgs/pull/234651 as a blocker for this to be merged.

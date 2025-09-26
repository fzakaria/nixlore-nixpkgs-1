From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Fri, 26 Sep 2025 06:37:42 +0000
Message-ID: <401257.c3336997966@nixpkgs.nixlore.dev>
In-Reply-To: <401257@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#issuecomment-3336997966
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't look too bad, but there is a couple aspects that can imo be improved while we are here.

Thanks for your review, @LordGrimmauld. While improvements are nice, I think we should limit the scope of this PR to splitting `fltk`, else it can become difficult to review and therefore merge. Then I believe, we can address the package failure and your suggestions in a followup PR.

> (This _does_ technically cause the FLTK 1.3 derivation to be re-evaluated, but it's because I changed a `--replace` to a `--replace-fail`.)

If you'd like, we can undo this change so that we keep 0 rebuilds, then include it again in the followup. Perhaps this can help merge this PR faster since it's just a refactor.

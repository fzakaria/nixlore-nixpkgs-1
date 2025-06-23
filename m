From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/{check,reviewers}: don't run on staging-like PRs
Date: Mon, 23 Jun 2025 11:09:48 +0000
Message-ID: <418496.c2995995475@nixpkgs.nixlore.dev>
In-Reply-To: <418496@nixpkgs.nixlore.dev>
References: <418496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418496#issuecomment-2995995475
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged and backported this, then dismissed the faulty review in #418358, then triggered a run of the periodic merges. After #418358 got updated again, the check-cherry picks job did *not* run again as expected, thus this unhelpful automated review is now gone. Mission accomplished.

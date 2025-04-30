From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] Reanimate pandoc on i686
Date: Wed, 30 Apr 2025 21:58:39 +0000
Message-ID: <403111.r2808609635@nixpkgs.nixlore.dev>
In-Reply-To: <403111@nixpkgs.nixlore.dev>
References: <403111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403111#pullrequestreview-2808609635
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am not too familiar with haskell stuff, my approve should not be enough to merge this.
I confirmed the patch being just formatting changes from the PR that is open upstream.
I have started a build on dependents to see whether this does actually fix things.
So far, only `gperftools` failed (which could be bad, seeing as it goes to imagemagick - not sure what other fallout that causes on i686).

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>

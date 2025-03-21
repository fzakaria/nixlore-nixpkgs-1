From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.mu4e: patch in mu binary
Date: Fri, 21 Mar 2025 14:39:27 +0000
Message-ID: <391791.r2706198764@nixpkgs.nixlore.dev>
In-Reply-To: <391791@nixpkgs.nixlore.dev>
References: <391791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391791#pullrequestreview-2706198764
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package already has `propagatedUserEnvPkgs = [ mu ];` which means `mu` will be installed together with `mu4e` and available at runtime.  So this patch does not bring in much new value.  In addition, a patch has a chance to fail, which increases maintenance burden.

I am slightly for not merging it.

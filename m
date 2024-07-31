From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mlflow: add `setuptools` to `propagatedBuildInputs`
Date: Wed, 31 Jul 2024 19:58:32 +0000
Message-ID: <330747.c2261341276@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261341276
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I suggest you run `nixpkgs-review pr 330747 --post-result` (requires GITHUB_TOKEN) for showing this is not breaking anything downstream.
Broken packages should match to master. Like, all packages that work in master, should work here too.

This is a general advice that repeats for other PRs you propose. While I understand the code here is likely good. That's how we guarantee we aren't breaking anything. Or there isn't anything unusual happening. We are better not assuming we know best.

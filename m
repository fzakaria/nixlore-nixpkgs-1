From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "python312Packages.numba: use a single numpy version; don't propagate it"
Date: Wed, 04 Sep 2024 21:38:28 +0000
Message-ID: <338884.r2281448695@nixpkgs.nixlore.dev>
In-Reply-To: <338884@nixpkgs.nixlore.dev>
References: <338884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338884#pullrequestreview-2281448695
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry but I don't agree with this policy. If there was a single `numpy` version in all of `python3.pkgs`, we wouldn't have argued so much. If you'd be able to iterate all usages of `numpy_1` and make sure that there are no breakages when that is upgraded to `numpy_2`, I will let it go.

From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/importNpmLock.buildNodeModules: Add note regarding package-lock-only
Date: Fri, 28 Mar 2025 08:09:18 +0000
Message-ID: <393699.r2724608051@nixpkgs.nixlore.dev>
In-Reply-To: <393699@nixpkgs.nixlore.dev>
References: <393699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393699#pullrequestreview-2724608051
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lgtm. Can you add something like the suggestion?
I was a bit confused at first. Because the npm docs don't explain `--package-lock-only` at all.

I then remembered that i wanted to introduce the same convention in a downstream project and why.

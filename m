From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Fri, 25 Oct 2024 18:43:45 +0000
Message-ID: <342961.c2438576336@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2438576336
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Frontear I was looking to update `libimobiledevice-glue` to its latest released version, 1.3.1. Would be best to have it point to a stable release now that there's one supporting `libtatsu`.

I'd do this but as you've probably seen from upstream's behaviour they don't leverage proper releases often enough for this change to be worth it.

At best, we'd move to their latest release, then a couple months down the line the release would need to point back onto an unstable revision because no new tags have happened since.

To clarify, I can absolutely bump the PR no problem, but I don't think its worth to use their new tag, instead I'd just point to the latest commit.

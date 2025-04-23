From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openimageio: 2.5.16.0 -> 3.0.5.0
Date: Wed, 23 Apr 2025 12:09:35 +0000
Message-ID: <401089.r2787021798@nixpkgs.nixlore.dev>
In-Reply-To: <401089@nixpkgs.nixlore.dev>
References: <401089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401089#pullrequestreview-2787021798
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! (Comments based on diffs only, have not yet done build testing)

I have a mild preference for the commits to be something like:

- openimageio: move to by-name
- openimageio: 2.5.16.0 -> 2.5.17.0, fix incorrect license
- openimageio: 2.5.17.0 -> 3.0.5.0; openimageio_2: init at 2.5.17.0

With all the necessary changes to dependents in that last one. This is to make bisecting easier—with the current commits in the PR the majority of commits have various drvs (presumably) failing to build.

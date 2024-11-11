From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gdal: disable flaky tests; fix darwin
Date: Mon, 11 Nov 2024 14:25:36 +0000
Message-ID: <354783.c2468304296@nixpkgs.nixlore.dev>
In-Reply-To: <354783@nixpkgs.nixlore.dev>
References: <354783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354783#issuecomment-2468304296
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @khaneliman , thank you very much for your PR. It looks good to me, but I'm not sure if we can bump GDAL version at [this stage of release](https://github.com/NixOS/nixpkgs/issues/339153).

If you're worried about bumping the version, I could pull that part out and just disable the failing tests for this release. I didn't think the minor version bump would be blocking, though. (But, I'm not familiar with their versioning semantics)

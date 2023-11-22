From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: unstable-2023-04-23 -> unstable-2023-10-22; harec: unstable-2023-04-23 -> unstable-2023-10-23
Date: Wed, 22 Nov 2023 10:53:58 +0000
Message-ID: <266456.c1822540969@nixpkgs.nixlore.dev>
In-Reply-To: <266456@nixpkgs.nixlore.dev>
References: <266456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266456#issuecomment-1822540969
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, @starzation.

I'm planning to do this, but firstly this [PR](https://github.com/NixOS/nixpkgs/pull/265124#issue-1975311634) must be merged: the most recent versions of `Hare` need the `leap-seconds.list` file for both its test suite and its [timekeeping needs](https://harelang.org/distributions/).

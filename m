From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: unstable-2023-04-23 -> unstable-2023-10-22; harec: unstable-2023-04-23 -> unstable-2023-10-23
Date: Tue, 21 Nov 2023 23:47:36 +0000
Message-ID: <266456.c1821871604@nixpkgs.nixlore.dev>
In-Reply-To: <266456@nixpkgs.nixlore.dev>
References: <266456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266456#issuecomment-1821871604
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@majiru, @pbsds, I was thinking about the changes I've made to `qbe` on both `hare` and `harec`. 

As of now:

1. if the user overrides the `qbe` argument of `harec` with `override`, any change made to its `src` or `version` would not matter, since they are locally overwritten.
1. Moreover, the change made to `hare` will cause breakage to any code that needs the `qbe` argument on it, since it is now removed.

Are those acceptable changes?

**Note**: Do feel free to ignore this comment, if this is considered a misused `ping`.

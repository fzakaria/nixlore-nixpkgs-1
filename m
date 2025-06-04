From: "vaxerski" <vaxerski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprgraphics: revert switch to spng
Date: Wed, 04 Jun 2025 14:14:26 +0000
Message-ID: <413682.c2940206739@nixpkgs.nixlore.dev>
In-Reply-To: <413682@nixpkgs.nixlore.dev>
References: <413682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413682#issuecomment-2940206739
X-GitHub-Login: vaxerski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply put: this patch is idiotic.

- spng is extensively fuzz tested with google's oss-fuzz. There are no known vulnerabilities. It's "unmaintained" because PNGs don't magically change and there isn't much left to do.
- cairo's png api is a **toy api** which they outline in the first sentences in the docs.
- replacing one api with another as a packager patch with 0 discussion with upstream is idiotic 

Please think before you jump to some arbitrary conclusion because then I get my nix guys message me like "oooooo dude you gotta see this" and I have better things to do than explain how software works to someone who should know that damn well.

Maybe it would make at least *some* sense if you suggested switching to a different library. But you didn't.

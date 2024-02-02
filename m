From: "vivlim" <vivlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fixup-yarn-lock / prefetch-yarn-deps can't parse some lockfiles
Date: Fri, 02 Feb 2024 06:43:36 +0000
Message-ID: <285703.c1923028691@nixpkgs.nixlore.dev>
In-Reply-To: <285703@nixpkgs.nixlore.dev>
References: <285703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285703#issuecomment-1923028691
X-GitHub-Login: vivlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tagging mastodon maintainers (@happy-river @erictapen @izorkin @ghuntley) as a heads up, since without a workaround, applying the fix for [this critical security issue announced today](https://github.com/mastodon/mastodon/security/advisories/GHSA-3fjr-858r-92rw) is blocked.

(edit: here's my modified script: [update.sh.txt](https://github.com/NixOS/nixpkgs/files/14136148/update.sh.txt)
I can't easily link to it in context because it's in a private repo off of github.)

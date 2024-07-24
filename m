From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python312Packages.python-apt: 2.7.6 -> 2.8.0
Date: Wed, 24 Jul 2024 14:55:01 +0000
Message-ID: <329667.r2196991654@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667#pullrequestreview-2196991654
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, thank you for this - and there are some patterns here I'll carry forward in maintaining these packages. I originally introduced pydantic-yaml-0 because the upstream is a long way past v0, but these packages are unable to use the later versions...

I also just checked this out locally, built rockcraft and snapcraft and confirmed that they actually function! Charmcraft appears to be broken, but I think that's unrelated to this PR and I'll try to address that seperately.

Reviewed-by: jnsgruk <jnsgruk@users.noreply.github.com>

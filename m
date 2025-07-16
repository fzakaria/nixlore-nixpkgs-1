From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] separateDebugInfo: add symlinks to executable and source for debuginfod support
Date: Wed, 16 Jul 2025 07:26:42 +0000
Message-ID: <394674.c3077311222@nixpkgs.nixlore.dev>
In-Reply-To: <394674@nixpkgs.nixlore.dev>
References: <394674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394674#issuecomment-3077311222
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this caused some regressions in Lix that are quite hard for us to fix because `overrideAttrs` can't touch the inputs to this check: https://git.lix.systems/lix-project/lix/issues/917#issuecomment-13264

Now, we could just backport it and roll some releases, but that's kind of annoying, so I'm just going to point out that this has some annoying out-of-tree effects here in case there's a desire to fix it another way :)

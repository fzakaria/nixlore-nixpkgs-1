From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [Backport staging-23.11] gst_all_1.*,python3Packages.gst-python: 1.22.7 -> 1.22.8
Date: Sun, 31 Dec 2023 00:33:40 +0000
Message-ID: <276134.c1872636259@nixpkgs.nixlore.dev>
In-Reply-To: <276134@nixpkgs.nixlore.dev>
References: <276134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276134#issuecomment-1872636259
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still not totally sold on the "bump all together" thing but meh.

I'm actually happy to only bump one!

Even just bumping gst-plugins-bad is still a huge rebuild, though, and the bump has to happen anyway. So putting it in two PRs for what would probably be the same staging iteration for what is already a highly related set of packages that come from the same codebase would just feel weird (except for making which part deserves the security label slightly clearer maybe?)

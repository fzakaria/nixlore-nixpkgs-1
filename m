From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] postgresql: more cleanup
Date: Fri, 15 Mar 2024 18:02:07 +0000
Message-ID: <293996.c2000175106@nixpkgs.nixlore.dev>
In-Reply-To: <293996@nixpkgs.nixlore.dev>
References: <293996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293996#issuecomment-2000175106
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't expect the base branch to change much anymore - and even if it does, it would all be non-rebuilding refactors anyway. So I suggest you could already start reviewing the changes in here @Ma27? I think those are in good shape, too. I just added one more commit to deal with the failing regression tests on musl in a better way.

The meson based build is working fine now, but I haven't put that up in a PR, yet, because there's already enough of them open, all containing the same many unmerged commits.

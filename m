From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-branchless: 0.9.0 -> 0.10.0 & fix build
Date: Sat, 12 Oct 2024 15:17:14 +0000
Message-ID: <342278.c2408598373@nixpkgs.nixlore.dev>
In-Reply-To: <342278@nixpkgs.nixlore.dev>
References: <342278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342278#issuecomment-2408598373
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, upstream simply disabled the test suite for `git>=2.46`, see:
- https://github.com/arxanas/git-branchless/issues/1416
- https://github.com/arxanas/git-branchless/pull/1417

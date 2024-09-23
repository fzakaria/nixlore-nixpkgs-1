From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Mon, 23 Sep 2024 11:32:56 +0000
Message-ID: <330048.r2321916346@nixpkgs.nixlore.dev>
In-Reply-To: <330048@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#pullrequestreview-2321916346
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Once again, we shouldn't be applying patches like this that don't have a patch to an upstream fix, unless we're very confident that it's just not possible to find one.  It doesn't look to me like that's happened here yet.

Have we even determined that the right fix here isn't to do something to our wrapper?

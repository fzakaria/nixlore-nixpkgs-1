From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-annex: work around corrupted store paths of dependencies
Date: Mon, 18 Nov 2024 12:59:45 +0000
Message-ID: <356918.c2482981182@nixpkgs.nixlore.dev>
In-Reply-To: <356918@nixpkgs.nixlore.dev>
References: <356918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356918#issuecomment-2482981182
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `nixpkgs-review` still runs for `x86_64-darwin` because of the `datalad` programs (which take.. _forever_). But this also means `git-annex` works and this should be good to merge

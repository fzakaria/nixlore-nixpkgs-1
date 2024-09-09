From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: git-branchless
Date: Mon, 09 Sep 2024 19:58:28 +0000
Message-ID: <338971.c2338967164@nixpkgs.nixlore.dev>
In-Reply-To: <338971@nixpkgs.nixlore.dev>
References: <338971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338971#issuecomment-2338967164
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The incompatibility with Git 2.45 and 2.46 is [already fixed upstream](https://github.com/arxanas/git-branchless/pull/1322), but pending a new release. Maybe the relevant PR could be applied as a patch until the release of 0.10.0.

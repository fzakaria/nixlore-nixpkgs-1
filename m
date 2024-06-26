From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Wed, 26 Jun 2024 11:08:10 +0000
Message-ID: <322042.c2191428166@nixpkgs.nixlore.dev>
In-Reply-To: <322042@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#issuecomment-2191428166
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I guess it's the commit names that ofborg looks at, not PR name; @djacu could you please update the commit message as per https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions? (if you browse through the "show all checks" you'll see that ofborg evaluated all outPaths but it skipped building ffcv

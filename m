From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ffcv: fix tests
Date: Wed, 26 Jun 2024 15:39:57 +0000
Message-ID: <322042.c2192022653@nixpkgs.nixlore.dev>
In-Reply-To: <322042@nixpkgs.nixlore.dev>
References: <322042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322042#issuecomment-2192022653
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For python packages it ofborg does want the minor version of the package set specified too (`python311Packages.ffcv`), which I only recently discovered. But this is now good enough for merging

@ofborg build python3Packages.ffcv

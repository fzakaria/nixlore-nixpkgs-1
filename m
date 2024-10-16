From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kpcli: KDBX 4 support
Date: Wed, 16 Oct 2024 10:49:34 +0000
Message-ID: <348984.c2416447543@nixpkgs.nixlore.dev>
In-Reply-To: <348984@nixpkgs.nixlore.dev>
References: <348984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348984#issuecomment-2416447543
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> z88dk has its own IteratorSimple, it's a bit unexpected that this triggers a rebuild

I moved that IteratorSimple to the perl package set. It probably rebuilds because the order of packages used in z88dk changed.

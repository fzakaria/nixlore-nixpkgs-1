From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix unstable Gentoo patch URLs
Date: Tue, 26 Nov 2024 19:35:22 +0000
Message-ID: <359355.c2501768954@nixpkgs.nixlore.dev>
In-Reply-To: <359355@nixpkgs.nixlore.dev>
References: <359355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359355#issuecomment-2501768954
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm wondering.. would it make sense to have fetchpatch and co. in nixpkgs reject these URLs automatically?
There are a bunch more anti-patterns like fetching from a specific branch of a repository.
It would even be enough to catch these for the first run of the FOD.

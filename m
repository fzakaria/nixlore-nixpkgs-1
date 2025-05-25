From: "lonyelon" <lonyelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8852au: fix build
Date: Sun, 25 May 2025 10:23:50 +0000
Message-ID: <410672.r2866797922@nixpkgs.nixlore.dev>
In-Reply-To: <410672@nixpkgs.nixlore.dev>
References: <410672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410672#pullrequestreview-2866797922
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice, thanks for taking care of this package, I was away and have no 8852au devices anymore, so I didn't notice the break.

As for the patch, it is good, but maybe it should be sent as a PR for the upstream repo. The problem is that, sadly, Larry W. Finger (the developer/maintainer for these drivers) passed away last year, and as far as I know no one has stepped up to replace him.

Thanks for the PR and rest in peace Larry, you really helped the community.

Reviewed-by: lonyelon <lonyelon@users.noreply.github.com>

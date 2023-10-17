From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use `mkPackageOption`
Date: Tue, 17 Oct 2023 23:03:44 +0000
Message-ID: <261702.c1767326047@nixpkgs.nixlore.dev>
In-Reply-To: <261702@nixpkgs.nixlore.dev>
References: <261702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261702#issuecomment-1767326047
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank Mostly for ease of backporting, at least for however many days we have left. A treewide PR from `mkPackageOptionMD` to `mkPackageOption` will probably be done at some point in 23.11, as `mkPackageOptionMD` stuff existed before this PR.

Edit: On second thought, I realize this doesn't make sense. Changes usually don't get backported as entire files, only the commits themselves. And since there are no reason to backport this change, I could've just as well just used `mkPackageOption`

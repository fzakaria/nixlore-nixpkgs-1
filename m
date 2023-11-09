From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python311Packages.shapely:_2.0.1_=E2=86=92_2.0.?= =?utf-8?q?2?=
Date: Thu, 09 Nov 2023 11:44:41 +0000
Message-ID: <263989.r1722349271@nixpkgs.nixlore.dev>
In-Reply-To: <263989@nixpkgs.nixlore.dev>
References: <263989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263989#pullrequestreview-1722349271
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> As the main investigator of #255262, I personally prefer `cd $out` - if we suspect upstream doesn't install all tests, perhaps we can check that by listing what gets installed in the package vs what's in the source? I doubt upstream won't install either all of none.
> 
> In any case, a link to #255262 near the workaround (which ever you'd eventually choose) would be great.

I prefer `cd $out` as well. Current `cp` workaround might in theory prevent losing some test, but I wouldn't go this way  until we know that this can happen.

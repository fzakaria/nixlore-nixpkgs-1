From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: make getFirstOutput support strings
Date: Sun, 25 May 2025 15:11:18 +0000
Message-ID: <410779.c2907883585@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779#issuecomment-2907883585
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* lib/attrsets: make getBin and co respect outputBin if set
* sdl2-compat: set meta.mainProgram

I dropped the two commits named above, but kept the rest since the fixes along the way still apply. I'll open a treewide pr for the alternative approach


refs for posterity:

* 990861d8d84feb8828a22653e70e4c7e5c8979ab
* 4630d5d8bd2b9ee41717da0fb17483fa0a953de9

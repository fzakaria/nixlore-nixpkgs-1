From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `lib.attrsets.collect'`
Date: Fri, 04 Apr 2025 13:48:51 +0000
Message-ID: <342330.r2743064420@nixpkgs.nixlore.dev>
In-Reply-To: <342330@nixpkgs.nixlore.dev>
References: <342330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342330#pullrequestreview-2743064420
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm after thinking about #395160
These are kind of duplicates of each other.
The only major difference is that the other PR has a value function `f` to produce the result.
Also it has a slight difference in the recursion flow.

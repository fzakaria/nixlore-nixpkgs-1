From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: add `lib.attrsets.collect'`
Date: Fri, 04 Apr 2025 13:51:14 +0000
Message-ID: <342330.r2743070784@nixpkgs.nixlore.dev>
In-Reply-To: <342330@nixpkgs.nixlore.dev>
References: <342330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342330#pullrequestreview-2743070784
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like https://github.com/NixOS/nixpkgs/pull/342330 is bit of a duplicate of this.
The other PR also has some `f` to apply to the returned value.
And there is a slight difference in the recursion flow.

From: "MonaMayrhofer" <MonaMayrhofer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tracy: 0.11.1 -> 0.12.1
Date: Fri, 25 Jul 2025 13:15:24 +0000
Message-ID: <417618.c3117778271@nixpkgs.nixlore.dev>
In-Reply-To: <417618@nixpkgs.nixlore.dev>
References: <417618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417618#issuecomment-3117778271
X-GitHub-Login: MonaMayrhofer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no. Yes you are correct. How horrible...

Phew... I don't really know CPM either, except from what I learned by trying to create this PR...

Maybe simply removing the patch part from the `${CPM_ARGS_UNPARSED_ARGUMENTS}` before the hash happens might do the trick ... maybe i could simply skip the hash part alltogether? Like the cache only exists while this package is being built, so there's really no reason to have it be hygienic...
Still feels very hacky tho...

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.recursiveCollect: init
Date: Wed, 07 Aug 2024 03:16:13 +0000
Message-ID: <331375.r2222553122@nixpkgs.nixlore.dev>
In-Reply-To: <331375@nixpkgs.nixlore.dev>
References: <331375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331375#pullrequestreview-2222553122
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See also https://github.com/NixOS/nixpkgs/pull/331384#issuecomment-2272521787. And similarly to https://github.com/NixOS/nixpkgs/pull/331384#pullrequestreview-2222548015, how about `recursiveCollect` instead? Then we could also consider renaming `collect` to `attrsRecursiveCollect` in the future

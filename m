From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.0.4 -> 1.1.0-unstable-2024-01-22
Date: Mon, 22 Jan 2024 17:08:29 +0000
Message-ID: <282448.c1904440595@nixpkgs.nixlore.dev>
In-Reply-To: <282448@nixpkgs.nixlore.dev>
References: <282448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282448#issuecomment-1904440595
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh this is an interesting failure of the [new `pkgs/by-name` check](https://github.com/NixOS/nixpkgs/pull/275539), I think it needs some adjustment. I'll look into it, but you can ignore this CI failure, merging the PR won't cause problems.

Edit: CI fix in https://github.com/NixOS/nixpkgs/pull/283017

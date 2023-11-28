From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 28 Nov 2023 17:17:52 +0000
Message-ID: <270537.c1830332077@nixpkgs.nixlore.dev>
In-Reply-To: <270537@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#issuecomment-1830332077
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd rather make this be unified with `pkgs/by-name` than a separate convention.

That makes sense, but I'd rather not lose the recursive behavior here (subdirectories are also mapped to nested package attributes). I'll see if I can prototype a version with optional two-letter shards and optional directory recursion.

Where should I put tests for this?

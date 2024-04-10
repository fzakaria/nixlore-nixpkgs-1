From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neorg: init at 8.4.0-1
Date: Wed, 10 Apr 2024 21:16:09 +0000
Message-ID: <302442.c2048448989@nixpkgs.nixlore.dev>
In-Reply-To: <302442@nixpkgs.nixlore.dev>
References: <302442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302442#issuecomment-2048448989
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there were luarocks lockfiles with checksums that can be checked via nix, we could support the dependency pinning. 
The shortterm solution looks to me like `doJailbreak` in haskell, aka ignore the dependencies constraints (or convert them to lower bounds ?) and rely on the tests to check it works.

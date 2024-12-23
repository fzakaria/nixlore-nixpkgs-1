From: "justanotherariel" <justanotherariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 3.5.9 -> 3.6.6
Date: Mon, 23 Dec 2024 11:36:11 +0000
Message-ID: <367347.c2559523235@nixpkgs.nixlore.dev>
In-Reply-To: <367347@nixpkgs.nixlore.dev>
References: <367347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367347#issuecomment-2559523235
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And you can (and should) test your chages in nixpkgs by checking out the repository/branch, and then executing `nix run .#morgen` in that directory, if you have nix experimental commands enabled. There's probably a way to do it with `nix-shell` too. If you need an update quickly, you can include your own git patches when importing nixpkgs in your flake - but that may be a bit too advanced.

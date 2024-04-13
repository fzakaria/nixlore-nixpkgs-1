From: "leomeinel" <leomeinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild boot --flake .` fails due to build error for `git-2.42.0`
Date: Sat, 13 Apr 2024 11:43:41 +0000
Message-ID: <300212.c2053622459@nixpkgs.nixlore.dev>
In-Reply-To: <300212@nixpkgs.nixlore.dev>
References: <300212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300212#issuecomment-2053622459
X-GitHub-Login: leomeinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this only happens when applying updates, if I keep my `flake.lock` I can rebuild without any issues. Just wanted to add that in case anyone needs further context.

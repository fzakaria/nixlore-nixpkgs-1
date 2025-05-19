From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mold 2.39 segfault on darwin
Date: Mon, 19 May 2025 06:23:44 +0000
Message-ID: <407674.c2889762448@nixpkgs.nixlore.dev>
In-Reply-To: <407674@nixpkgs.nixlore.dev>
References: <407674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407674#issuecomment-2889762448
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>this was suggested a couple of weeks ago

Not quite. If you look more closely, what was suggested was to replace tbb in another file, not with an older version.

>s/tbb_2022_0/tbb/

It won't build with the 2020 tbb.
What would be more benefic would be to find out why there is a problem on nix, when there is none on homebrew.

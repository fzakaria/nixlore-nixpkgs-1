From: "rage28" <rage28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libuv: 1.50.0 fails its test-suite on macOS, breaking nix-darwin builds
Date: Wed, 10 Sep 2025 12:11:23 +0000
Message-ID: <403235.c3274674504@nixpkgs.nixlore.dev>
In-Reply-To: <403235@nixpkgs.nixlore.dev>
References: <403235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403235#issuecomment-3274674504
X-GitHub-Login: rage28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same exact problem with failing tests. First it was libuv, then graphite, then python-sh package and now python-cherrypy. Each time I made an overlay for the failing package and set the `doCheck = false` param as a workaround, but this seems like a whack-a-mole.

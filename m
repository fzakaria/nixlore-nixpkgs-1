From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo7: 7.1 -> 7.1.1
Date: Sun, 15 Sep 2024 09:37:48 +0000
Message-ID: <340523.c2351497122@nixpkgs.nixlore.dev>
In-Reply-To: <340523@nixpkgs.nixlore.dev>
References: <340523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340523#issuecomment-2351497122
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mirkolenz Maybe you could try and just build texinfo7 as @emilazy suggested by runing `nix build -o result-texinfo7 github:NixOS/nixpkgs/pull/340523/merge#texinfo7` and then verifying that `./result-texinfo7/bin/texi2any --version` contains 7.1.1

Confirmed on `aarch64-darwin`

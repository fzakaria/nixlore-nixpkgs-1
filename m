From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: pkgs{compressDrv,compressDrvWeb} improve clarity
Date: Mon, 05 Aug 2024 19:03:46 +0000
Message-ID: <332466.c2269721384@nixpkgs.nixlore.dev>
In-Reply-To: <332466@nixpkgs.nixlore.dev>
References: <332466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332466#issuecomment-2269721384
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Problem on master?!

Uh, shouldn't it was build from github ci 8 hrs ago.

Are you building on darwin?

Otherwise it seems some random npm dependency has changed the nar hash / integrity... which maybe ci doesnt experience, since it has nix-community binary cache ...

I'll update the npm lockfile real quick

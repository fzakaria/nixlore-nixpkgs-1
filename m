From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php-simplexml-8.1.2
Date: Tue, 30 Jul 2024 17:26:33 +0000
Message-ID: <331126.c2258852372@nixpkgs.nixlore.dev>
In-Reply-To: <331126@nixpkgs.nixlore.dev>
References: <331126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331126#issuecomment-2258852372
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra build `php81Extensions.simplexml`:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.php81Extensions.simplexml.x86_64-linux
https://hydra.nixos.org/build/267699505

`php82Extensions.simplexml` and `php83Extensions.simplexml` seem fine:
https://hydra.nixos.org/build/267607665
https://hydra.nixos.org/build/267656758

Probably related:
https://github.com/NixOS/nixpkgs/pull/330299 (fixes for 8.2 and 8.3 with same error)

8.1 is out of active support, so there was no backport for https://github.com/php/php-src/pull/14789 from upstream

PS you did not ping any maintainers for that package, so they would need to notice this issue (which is unlikely)

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Sat, 23 Nov 2024 17:19:25 +0000
Message-ID: <357774.c2495546705@nixpkgs.nixlore.dev>
In-Reply-To: <357774@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#issuecomment-2495546705
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately that perl module is used by mariadb-server -> akonadi -> default Plasma setup. So I don't see a much better solution.

The rest of the changes seem good, but I would prefer to see if we can solve the `libmysqlclient` issue before resigning ourselves to simply pinning an old broken version of a Perl package forever. We have over a week and probably multiple until `staging-next`, there’s no rush.

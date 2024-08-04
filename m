From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-pdlib-1.1.0/lib/php/extensions/pdlib.so: undefined symbol: cblas_strsm when nextcloud-occ is used
Date: Sun, 04 Aug 2024 07:22:00 +0000
Message-ID: <318913.c2267388162@nixpkgs.nixlore.dev>
In-Reply-To: <318913@nixpkgs.nixlore.dev>
References: <318913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318913#issuecomment-2267388162
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing, I didnt virtually changed anything regarding nextcloud when upgrading from 23.11 to 24.05 and the bug appeared after the upgrade, Ive tried many things, like changing the compile flags, and checking the file that loads php.ini files, it all seems to be working in order, I also tried what you did, when it comes to downgrading php, but I don't think it's an issue with php, I checked the git history, and tried undoing this nix commit with a flake input https://github.com/NixOS/nixpkgs/commit/c759efa5e7f825913f9a69ef20f025f50f56dc4d and didn't helped either, so it may be a problem with nextcloud, but I am clueless on how to look into that, nextcloud has also shown me some other bugs (minor tho) as of lately

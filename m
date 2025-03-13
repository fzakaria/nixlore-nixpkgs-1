From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keen4: drop
Date: Thu, 13 Mar 2025 21:13:13 +0000
Message-ID: <389359.c2722703788@nixpkgs.nixlore.dev>
In-Reply-To: <389359@nixpkgs.nixlore.dev>
References: <389359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389359#issuecomment-2722703788
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[archive.org](https://ia800901.us.archive.org/view_archive.php?archive=/10/items/msdos_Commander_Keen_4_-_Secret_of_the_Oracle_1991/Commander_Keen_4_-_Secret_of_the_Oracle_1991.zip) provides the old disk contents as archive
It also has an online version running dosbox in the browser: https://archive.org/details/msdos_Commander_Keen_4_-_Secret_of_the_Oracle_1991

This means the missing source origin is technically fixable.

As to legal stuff: I am not an expert. However, [Mobygames lists this particular title as shareware](https://www.mobygames.com/game/219/commander-keen-4-secret-of-the-oracle/). Similar, the archive.org [wayback machine](https://web.archive.org/web/20060103135406/http://www.apogee1.com/keen4/) displaying a snapshot of the original official page lists this as shareware.

This has me believe this is not a legal issue.

That said: I am not opposed to dropping this package - i suspect there may be very little users, maybe even none. The package never had a maintainer in the past 20 years and was added by eelco as a proof-of-concept for dosbox. It does not list a main program, homepage, or even proper sources. By all modern quality standards, this package is a no-go.

From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: Switch to projectignis for card image downloads
Date: Thu, 29 May 2025 22:08:47 +0000
Message-ID: <411814.c2920695114@nixpkgs.nixlore.dev>
In-Reply-To: <411814@nixpkgs.nixlore.dev>
References: <411814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411814#issuecomment-2920695114
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should not spend our time fixing non-existent problems

Existing problem: Prerelease cards have ***no*** images, because only `pics.projectignis.org` provides them, and `images.ygoprodeck.com` doesn't.

This was reported as an issue on the EDOPro discord, and was debugged down to us not using `pics.projectignis.org`.

I had to instruct the user in question to override `pics_url` with the `pics.projectignis.org` one so the images get downloaded.

This is causing the quality of our package to be lowered compared to original binaries. Using `pics.projectignis.org` by default would bring our quality on-par with original binaries.

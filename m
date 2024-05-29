From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] yt-dlp: 2024.4.9 -> 2024.5.27
Date: Wed, 29 May 2024 10:18:14 +0000
Message-ID: <315556.c2137062789@nixpkgs.nixlore.dev>
In-Reply-To: <315556@nixpkgs.nixlore.dev>
References: <315556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315556#issuecomment-2137062789
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3 packages failed to build:
> - gonic
> - moodle-dl
> - moodle-dl.dist

`moodle-dl` fails to build due to an issue with `python311Packages.aioopenssl` which is present in `release-24.05` (as of 8bdd5026f4b0378f90c0efe55131ca4f21bf7a4b)

Unsure why `gonic`'s testsuite fails

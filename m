From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Mon, 11 Mar 2024 10:13:31 +0000
Message-ID: <272838.c1988052170@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-1988052170
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @zeuner. Do you want some help with this ? It would be very valuable to get the latest version of `tensorflow`. Some packages seems not to work with 2.13 (like the latest version of keras for instance).

My apologies for the slow response. There still seem to be hard to reproduce issues with the build as I've been using 2.14 and 2.15 (also with keras) here successfully, but there are still failures in the CI. 2.15 succeeded lately, though: https://github.com/NixOS/nixpkgs/pull/278616/checks?check_run_id=21654292345

Will rebase and see if I can figure out what is still going wrong when ofborg builds.

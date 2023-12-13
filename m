From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver isn't working with tidal plugin
Date: Wed, 13 Dec 2023 21:09:38 +0000
Message-ID: <271880.c1854704528@nixpkgs.nixlore.dev>
In-Reply-To: <271880@nixpkgs.nixlore.dev>
References: <271880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271880#issuecomment-1854704528
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I went to spin this up I discovered that library importing was failing with the same error. After some troubleshooting another vendored version of this library was found. Cleaning this up and upgrading AudioScan to the slimserver fork resolved library importing, and I verified Qobuz is also playing. 

@ChrisOboe and @antonmosich can you test this PR to see if it fixes your issues? Thanks! https://github.com/NixOS/nixpkgs/pull/274070

Feel free to comment or reopen if still having this issue.

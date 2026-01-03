From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] glibc: 2.40-66 -> 2.42-47
Date: Sat, 03 Jan 2026 19:40:03 +0000
Message-ID: <379542.c3707305004@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542#issuecomment-3707305004
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I managed to rebuild my laptop's configuration on this branch and can boot into a system built with glibc 2.42.

I'd say we're good to go now. The Hydra jobset is looking quite good (and most jobs are fallout of uvloop's flaky tests anyways). There's even documentation about the execstack topic now. I'm considering to add a dedicated glibc-shenanigans section to the nixpkgs manual which will also include the execstack part, but I think we're good with the release-notes section I added.

Reviews would be very welcome.
cc @trofi @vcunat @mweinelt @k900

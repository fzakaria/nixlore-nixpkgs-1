From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: fix silent failure for uefiCapsuleSettings to ever be added
Date: Sat, 09 Mar 2024 21:17:23 +0000
Message-ID: <294544.c1986983019@nixpkgs.nixlore.dev>
In-Reply-To: <294544@nixpkgs.nixlore.dev>
References: <294544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294544#issuecomment-1986983019
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @r-vdp: I'm was planning to merge, but do you want to test it first?

It looks to me that we want this PR in any case, we're definitely applying `//` to the wrong value currently.

Whether this PR is sufficient to fix the issue, is not clear to me and I'm not able to test this for the moment.

So I'm ok with merging this in any case, but I'd also be fine with using this PR to get to the bottom of why the uefi section seems to be missing for some people.

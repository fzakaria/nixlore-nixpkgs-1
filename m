From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: replace deprecated lastlog with lastlog2
Date: Sat, 20 Jan 2024 18:21:05 +0000
Message-ID: <282337.c1902223596@nixpkgs.nixlore.dev>
In-Reply-To: <282337@nixpkgs.nixlore.dev>
References: <282337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282337#issuecomment-1902223596
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated PR name to more accurately reflect the purpose of these changes.

It looks like lastlog2 will be merged into `util-linux`, so this might be relatively short lived (https://github.com/util-linux/util-linux/pull/2508), nonetheless I don't think it hurts to sort it out now, and just drop `pam_lastlog2` once it becomes part of `util-linux` in a future release.

I have pam_wtmpd in a branch, untested: https://github.com/amaxine/nixpkgs/tree/pam_wtmpdb - this would fully replace lastlog functionality, though I'm not sure if that's necessary. I'm not super familiar with pam, or with everything that interacts with lastlog and wtmp.

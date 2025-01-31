From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] incus: 6.8.0 -> 6.9.0
Date: Fri, 31 Jan 2025 21:32:39 +0000
Message-ID: <376767.c2628435891@nixpkgs.nixlore.dev>
In-Reply-To: <376767@nixpkgs.nixlore.dev>
References: <376767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376767#issuecomment-2628435891
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, you could try reversing that patch to see if it fixes the issue. That was for qemu 9.2, which doesn't affect 24.11. I'll accept a PR to do so if it helps. Or we can revert this version and call non-LTS unsupported for the remainder of 24.11. 

I treat this package as a best effort on the stable release, but there's a point where it passes the amount of time I'm willing to spend to maintain. That's why LTS is the default :)

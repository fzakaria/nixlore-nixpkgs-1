From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.14 -> 6.15
Date: Wed, 28 May 2025 03:43:22 +0000
Message-ID: <411295.c2914801752@nixpkgs.nixlore.dev>
In-Reply-To: <411295@nixpkgs.nixlore.dev>
References: <411295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411295#issuecomment-2914801752
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Previous bumps went into `master`.

The [guidelines](https://github.com/NixOS/nixpkgs/tree/62b852f6c6742134ade1abdd2a21685fd617a291/CONTRIBUTING.md#changes-causing-mass-rebuilds) state beginning with 500 packages, it *can* be considered a mass rebuild, so its probably borderline.  If this was OK for `master` before, it should be OK still; but I suspect commits would feel more inclinded to merge it if it's targeted towards `staging`.

At the end, it's not my call; my approval stands, also for `master`!

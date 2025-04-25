From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] incus-lts,lxc,lxcfs: 6.0.3 -> 6.0.4
Date: Fri, 25 Apr 2025 03:49:47 +0000
Message-ID: <396030.c2829311453@nixpkgs.nixlore.dev>
In-Reply-To: <396030@nixpkgs.nixlore.dev>
References: <396030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396030#issuecomment-2829311453
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is fine to backport but would need to be validated before merged, e.g. the (somewhat flaky) test suite run successfully. Given 25.05 is out soon, and my limited bandwidth, I suspect I won’t be doing the backport.

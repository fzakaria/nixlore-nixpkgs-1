From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ovn-ctl: unable to source ovs-lib
Date: Tue, 17 Dec 2024 04:24:43 +0000
Message-ID: <365438.c2547479068@nixpkgs.nixlore.dev>
In-Reply-To: <365438@nixpkgs.nixlore.dev>
References: <365438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365438#issuecomment-2547479068
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this PR seems to fix that issue https://github.com/NixOS/nixpkgs/pull/365779

You may have guessed from that behaivor, but nobody is probably using this package. I created it hoping one day we would get full support, but it's a non-trivial module to build that nobody has built yet. I'd be open to reviewing PRs, but I currently have no plans to do more than keep the package alive.

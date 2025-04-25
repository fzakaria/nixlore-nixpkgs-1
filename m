From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] incus-lts,lxc,lxcfs: 6.0.3 -> 6.0.4
Date: Fri, 25 Apr 2025 20:55:17 +0000
Message-ID: <396030.c2831414819@nixpkgs.nixlore.dev>
In-Reply-To: <396030@nixpkgs.nixlore.dev>
References: <396030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396030#issuecomment-2831414819
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:/ Will need some further investigation then. You can get into the tests by building `nixosTests.incus-lts.container.driverInteractive` and running `./result/bin/nixos-test-driver`

Though sometimes it's easier or necessary to get it on a regular (non-nixos test) system.

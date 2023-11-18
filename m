From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Sat, 18 Nov 2023 05:02:14 +0000
Message-ID: <267640.c1817382590@nixpkgs.nixlore.dev>
In-Reply-To: <267640@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#issuecomment-1817382590
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not necessarily. what I am against is having this conversation 3 days before branch-off ...

I'd would suggest though to backport these changes then anyway after some testing. This is  common practice with all kinds of kernels and their associated out-of-tree drivers (zfs). And between branch off and the final release there is enough time. Considering that most bcachefs users are likely to be on a unstable system anyway. Other alternative would be to wait for a stable kernel to have bcachefs and do the switch then.

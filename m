From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: fix maintainer requests
Date: Fri, 03 Jan 2025 03:42:14 +0000
Message-ID: <370456.c2568656543@nixpkgs.nixlore.dev>
In-Reply-To: <370456@nixpkgs.nixlore.dev>
References: <370456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370456#issuecomment-2568656543
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @lilyinstarlight for [bringing to my attention](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$vDHN_zq2U21epnTPRs7IEK1WzxyLTA4CGmjzC6netbw?via=nixos.org&via=matrix.org&via=tchncs.de) that being part of the org is not enough to be able to be requested as a reviewer, which was the problem in https://github.com/NixOS/nixpkgs/pull/366046#issuecomment-2568376757. Now addressed with the [latest force push](https://github.com/NixOS/nixpkgs/compare/56df03bb4f39f83cacb0961d7f4926a37b0f99c1..077007a65827b7c8127458adf2c3661b91fc5545), which switches to checking that reviewers are repo collaborators. This was also [verified to work correctly](https://github.com/Infinisil-s-Test-Organization/nixpkgs/pull/40#issuecomment-2568654606).

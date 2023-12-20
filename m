From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-23.05] openssh: 9.3p2 -> 9.6p1
Date: Wed, 20 Dec 2023 20:13:21 +0000
Message-ID: <275587.c1865072171@nixpkgs.nixlore.dev>
In-Reply-To: <275587@nixpkgs.nixlore.dev>
References: <275587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275587#issuecomment-1865072171
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any particular reason why you didn't `cherry-pick -x` the individual commits like we normally do for backporting? See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes.

From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: add udevCheckHook
Date: Wed, 18 Jun 2025 15:43:25 +0000
Message-ID: <409564.c2984757855@nixpkgs.nixlore.dev>
In-Reply-To: <409564@nixpkgs.nixlore.dev>
References: <409564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409564#issuecomment-2984757855
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh no.... Probably remove `udevCheckHook` from fuse3 or lvm2? I did not yet check what adds the inf rec, but at a guess those are the breaks (most rev deps).
Probably need to null it conditionally to prevent rebuilds on non-musl. Checking.

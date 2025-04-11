From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 19.2.1 -> 19.2.2
Date: Fri, 11 Apr 2025 05:13:21 +0000
Message-ID: <397849.c2795853344@nixpkgs.nixlore.dev>
In-Reply-To: <397849@nixpkgs.nixlore.dev>
References: <397849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397849#issuecomment-2795853344
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aight, I'll see if I can roll this out tomorrow-ish (basically some time this weekend), however, I am still sort of forced [to backport a patch myself](https://tracker.ceph.com/issues/69418) currently, so I won't be testing the release verbatim \~.\~
And as always I'll be sitting on 24.11.

*Edit*: [the x86_64-linux build](https://hydra.cloud.bsocat.net/build/296596) will be running shortly, the [backport of this PR to 24.11](https://git.shell.bsocat.net/infra/tree/nixpkgs/patch/default.nix?h=staging#n10) is [pretty much automatic](https://git.shell.bsocat.net/infra/commit/?h=895aef127f64e75192ffb0bb6b77b042c6eb4a62), so if anyone wants to test this on 24.11 you can [pull the patched nixpkgs tarball](https://hydra.cloud.bsocat.net/build/296633).

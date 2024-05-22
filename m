From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: 6.6.0 -> 6.8.0
Date: Wed, 22 May 2024 18:32:36 +0000
Message-ID: <304745.c2125492092@nixpkgs.nixlore.dev>
In-Reply-To: <304745@nixpkgs.nixlore.dev>
References: <304745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304745#issuecomment-2125492092
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, nix-review wasn't able to build cepth, but building manually ceph in the nixpkgs checkout nixpkgs-review creates worked. So I guess it would work and the problem with nixpkgs-review is the that too many builds are started at the same time or something like that.

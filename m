From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Fix cross for most versions
Date: Wed, 06 Nov 2024 20:03:51 +0000
Message-ID: <353952.rc1831641534@nixpkgs.nixlore.dev>
In-Reply-To: <353952.rc1830402222@nixpkgs.nixlore.dev>
References: <353952@nixpkgs.nixlore.dev> <353952.rc1830402222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353952#discussion_r1831641534
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix

There's really nothing to strip out in this case, in any case it's often beneficial to leave partial cross fixes in anyways.

I added a comment to the commit message

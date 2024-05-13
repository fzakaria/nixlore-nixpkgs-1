From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.abjad: fix build
Date: Mon, 13 May 2024 04:31:44 +0000
Message-ID: <311252.r2051678772@nixpkgs.nixlore.dev>
In-Reply-To: <311252@nixpkgs.nixlore.dev>
References: <311252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311252#pullrequestreview-2051678772
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Note: I seem to be unable to run `nixpkgs_review`; the `nix-env -qaP` command (with some extra flags) required for the script seems to fail and I'm not sure why.

It might have been killed by the OOM killer, I fixed it by allocating a few gigs of swap space. nixpkgs-review does seem to take up quite a lot of memory.

LGTM :)

Reviewed-by: jtbx <jtbx@users.noreply.github.com>

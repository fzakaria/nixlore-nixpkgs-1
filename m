From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_31: 1.31.9+k3s1 -> 1.31.10+k3s1
Date: Thu, 03 Jul 2025 21:28:46 +0000
Message-ID: <422171.c3033725596@nixpkgs.nixlore.dev>
In-Reply-To: <422171@nixpkgs.nixlore.dev>
References: <422171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422171#issuecomment-3033725596
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  1 package failed to build:

Weird, I get the same error when running `nixpkgs-review` on the PR but running the update script locally gives the same diff and I can build `k3s_1_31` directly from the update branch without problems.

Edit:

`nix-build -A k3s_1_31 https://github.com/r-ryantm/nixpkgs/archive/7aedd60c3f02b2335761ce76af99245229e0bc1f.tar.gz` also works fine, could this be a problem with `nixpkgs-review`?

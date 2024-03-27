From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Wed, 27 Mar 2024 19:55:52 +0000
Message-ID: <296284.r1964606246@nixpkgs.nixlore.dev>
In-Reply-To: <296284@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#pullrequestreview-1964606246
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok. diffed 18 against git. looks good except for libcxx/default.nix.

git/libcxx/default.nix is not correct and should be refreshed from the one from 18/libcxx/default.nix

also noticed that 18/libcxx/default.nix is missing a flag (comment inline) so that should be added as well.

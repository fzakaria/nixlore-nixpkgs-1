From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Tue, 23 Jan 2024 15:04:49 +0000
Message-ID: <282034.rc1463419372@nixpkgs.nixlore.dev>
In-Reply-To: <282034.rc1463329833@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev> <282034.rc1463329833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#discussion_r1463419372
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix

> I wanted to check if we could eliminate the reference in patchPhase instead of the fixup somehow, but in principle, we could merge the intermediate results and have them boil in the unstable for a bit

That is probably possible, but requires a more complex patch of the build system (which is also more likely to break with updates).

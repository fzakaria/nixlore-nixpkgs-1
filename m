From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Fri, 08 Dec 2023 05:02:51 +0000
Message-ID: <270558.c1846551293@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1846551293
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know I'm coming in very late here, but the last working build of [nix-doom-emacs](https://github.com/nix-community/nix-doom-emacs) is on Emacs 28 and 29 [does not build unfortunately](https://github.com/nix-community/nix-doom-emacs/actions/runs/7033338605/job/19138941874). I depend on this for my day-to-day, some others probably do too though that number is dwindling. 

I'm not sure if this _should_ be a blocker, but there it is. 

(For me personally I guess I'd just revert in my fork or overlay and it's whatever. But it does break the already very broken NDE even more.)

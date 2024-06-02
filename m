From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_emacs:_migrate_pkgs/build-support/emacs_to_pkgs?= =?utf-8?q?/applications/editors/=E2=80=A6?=
Date: Sun, 02 Jun 2024 23:01:31 +0000
Message-ID: <315949.c2144049274@nixpkgs.nixlore.dev>
In-Reply-To: <315949@nixpkgs.nixlore.dev>
References: <315949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315949#issuecomment-2144049274
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am convinced by you.

One way to avoid conflict with changes targeting the staging branch is to wait for another staging cycle before merging this PR.  It is OK for you?


> * way before RFC 140 be a thing, emacs-modes floated around pkgs and it was migrated to elisp-packages. The benefits of this migration were rather small initially, nonetheless it certainly improved Emacs Nix ecosystem maintenance along the Nixpkgs life line, even more after that dreadful debasement of Emacs to staging.
>   
>   * About this, remember that [a mere 22-line modification that affects only Emacs Lisp packages](https://github.com/NixOS/nixpkgs/pull/316726) causes mass rebuilds.
> 

I do not follow.  That massive rebuild is caused by the changed attributes, such as `buildPhase` and `installPhase`, of derivations, which is orthogonal to file locations.

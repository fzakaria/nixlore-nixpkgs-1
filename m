From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] build-support/go: support `finalAttrs` through `lib.extendMkDerivation`
Date: Sat, 15 Mar 2025 22:01:49 +0000
Message-ID: <390220.rc1997348565@nixpkgs.nixlore.dev>
In-Reply-To: <390220.patch.fa65f09a8fc4@nixpkgs.nixlore.dev>
References: <390220@nixpkgs.nixlore.dev> <390220.patch.fa65f09a8fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390220#discussion_r1997348565
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix

Commit message for bac5e6f8fb9ca72073e9b0d1b857d1222de615a6 has a typo in it. Also, recommend doing what @JohnRTitor did and only doing the `nixfmt` _once_ instead of first, since the second commit is [quite hard to read due to indentation changes](https://discourse.nixos.org/t/git-blame-ignore-revs-and-build-helper-format-changes/61726).

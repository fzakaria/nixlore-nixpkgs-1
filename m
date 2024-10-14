From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 14 Oct 2024 19:46:55 +0000
Message-ID: <328247.rc1799997386@nixpkgs.nixlore.dev>
In-Reply-To: <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.patch.2aa951facd53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1799997386
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix

@DerDennisOP now that we're committing changes simultaneously, let's try to stick to `git commit --fixup`s instead of force-pushes, so it's easier to fuse changes. We can then run a single `git rebase --autosquash` before merging to master

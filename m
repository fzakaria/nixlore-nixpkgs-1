From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypercore: init at 11.7.0
Date: Fri, 09 May 2025 09:53:32 +0000
Message-ID: <403381.rc2081346122@nixpkgs.nixlore.dev>
In-Reply-To: <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
References: <403381@nixpkgs.nixlore.dev> <403381.patch.a580c9b1b26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403381#discussion_r2081346122
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypercore/package.nix b/pkgs/by-name/hy/hypercore/package.nix

The `maintainers: add` commit should only add you as a maintainer and nothing else. It should also come before any other commits (see [conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)). You can do `git reset HEAD~2` and make new commits for each change.

PS: please make sure you create the `maintainers` commit, first.

From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlp: 1.6.1 -> 1.7.0
Date: Wed, 16 Oct 2024 11:41:46 +0000
Message-ID: <348774.rc1802941516@nixpkgs.nixlore.dev>
In-Reply-To: <348774.patch.751e4a4c5de7@nixpkgs.nixlore.dev>
References: <348774@nixpkgs.nixlore.dev> <348774.patch.751e4a4c5de7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348774#discussion_r1802941516
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tlp/patches/0001-makefile-correctly-sed-paths.patch b/pkgs/tools/misc/tlp/patches/0001-makefile-correctly-sed-paths.patch

Don't lose the context, it's helpful for future readers.

You can `git am` the old patch, rebase on the release tag, and then `git format-patch` to produce the new one with the commit metadata intact.

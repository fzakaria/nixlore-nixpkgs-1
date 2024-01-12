From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psst: unstable-2023-05-13 -> unstable-2024-01-12
Date: Fri, 12 Jan 2024 12:27:04 +0000
Message-ID: <280477.rc1450366997@nixpkgs.nixlore.dev>
In-Reply-To: <280477.patch.2d36a09d8bb5@nixpkgs.nixlore.dev>
References: <280477@nixpkgs.nixlore.dev> <280477.patch.2d36a09d8bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280477#discussion_r1450366997
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/make-build-reproducible.patch b/pkgs/applications/audio/psst/make-build-reproducible.patch

`GIT_VERSION` should be set to `c70ace50e8c50c38dc6c4ea1156de2b50e6e76b5`. Maybe this can be done dynamically from the git rev in the nix expression.

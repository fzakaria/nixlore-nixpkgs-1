From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basedpyright: 1.17.5 -> 1.18.0
Date: Wed, 25 Sep 2024 22:08:54 +0000
Message-ID: <344536.patch.055a23646c7c@nixpkgs.nixlore.dev>
In-Reply-To: <344536@nixpkgs.nixlore.dev>
References: <344536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344536/commits/055a23646c7cd1e1f8134ea5d7689078c21316ee
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add a simple test that should output 3 errors
---
 .../by-name/ba/basedpyright/package-lock.json | 12307 +++++++++++++++-
 pkgs/by-name/ba/basedpyright/package.nix      |    53 +-
 2 files changed, 12161 insertions(+), 199 deletions(-)

[nixlore: this patch is 532099 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ba/basedpyright/package-lock.json b/pkgs/by-name/ba/basedpyright/package-lock.json
diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/055a23646c7cd1e1f8134ea5d7689078c21316ee.patch

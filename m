From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrangler: Fix broken workerd
Date: Fri, 01 Dec 2023 11:42:41 +0000
Message-ID: <271429.patch.285854318f0b@nixpkgs.nixlore.dev>
In-Reply-To: <271429@nixpkgs.nixlore.dev>
References: <271429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271429/commits/285854318f0b3470d4c2ea3ec6b67abd81e77c6a
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.nix           | 4710 +++++++++--------
 1 file changed, 2376 insertions(+), 2334 deletions(-)

[nixlore: this patch is 460982 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/285854318f0b3470d4c2ea3ec6b67abd81e77c6a.patch

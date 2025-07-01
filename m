From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] workflows/periodic-merge: remove 24.11
Date: Tue, 01 Jul 2025 12:49:08 +0000
Message-ID: <421486.patch.30ddfbb7c66d@nixpkgs.nixlore.dev>
In-Reply-To: <421486@nixpkgs.nixlore.dev>
References: <421486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421486/commits/30ddfbb7c66dcbe56969b2bf516b90acbe957976
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

24.11 is deprecated now.
---
 .github/workflows/periodic-merge-24h.yml | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index a76b2310492d..63e3dfd13887 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -31,10 +31,6 @@ jobs:
       max-parallel: 1
       matrix:
         pairs:
-          - from: release-24.11
-            into: staging-next-24.11
-          - from: staging-next-24.11
-            into: staging-24.11
           - from: release-25.05
             into: staging-next-25.05
           - from: staging-next-25.05

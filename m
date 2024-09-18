From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osquery: 5.12.2 -> 5.13.1
Date: Wed, 18 Sep 2024 13:48:23 +0000
Message-ID: <342807.patch.84b9dfea419d@nixpkgs.nixlore.dev>
In-Reply-To: <342807@nixpkgs.nixlore.dev>
References: <342807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342807/commits/84b9dfea419dc96fc9d4925fb8b02b2740baf60b
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/osquery/osquery/releases/tag/5.13.1
---
 pkgs/tools/system/osquery/info.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/osquery/info.json b/pkgs/tools/system/osquery/info.json
index c9a20c1e0f03..74792b7c5ebf 100644
--- a/pkgs/tools/system/osquery/info.json
+++ b/pkgs/tools/system/osquery/info.json
@@ -5,9 +5,9 @@
     },
     "osquery": {
         "fetchSubmodules": true,
-        "hash": "sha256-PJrGAqDxo5l6jtQdpTqraR195G6kaLQ2ik08WtlWEmk=",
+        "hash": "sha256-ZgIYPPfLNXuCVcz+9lmFnDAnpmlLBolt6mLsfGR8rvs=",
         "owner": "osquery",
         "repo": "osquery",
-        "rev": "5.12.2"
+        "rev": "5.13.1"
     }
 }

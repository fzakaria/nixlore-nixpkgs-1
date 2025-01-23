From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-hookshot: 5.4.1 -> 5.4.2
Date: Thu, 23 Jan 2025 23:09:51 +0000
Message-ID: <376253.patch.428641fea961@nixpkgs.nixlore.dev>
In-Reply-To: <376253@nixpkgs.nixlore.dev>
References: <376253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376253/commits/428641fea961b054bc6b1fdb76eaeb7abb3488c3
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-23197.

https://github.com/matrix-org/matrix-hookshot/releases/tag/5.4.2
https://github.com/matrix-org/matrix-hookshot/compare/5.4.1...5.4.2
---
 pkgs/by-name/ma/matrix-hookshot/pin.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-hookshot/pin.json b/pkgs/by-name/ma/matrix-hookshot/pin.json
index d6480bcc7a49..159c39c37da4 100644
--- a/pkgs/by-name/ma/matrix-hookshot/pin.json
+++ b/pkgs/by-name/ma/matrix-hookshot/pin.json
@@ -1,6 +1,6 @@
 {
-  "version": "5.4.1",
-  "srcHash": "sha256-SZRMPnX4B7CHIp3aH3hh4NFgkOitpDB2w4jZLtLf4nY=",
-  "yarnHash": "1rscx9w63hpypwyj5ccnb49iwn581971ajzhfsyz1kmaf87f7hm9",
-  "cargoHash": "sha256-slH/EcFvJ3gcCsRX3rkelQDlt0elpbXOT/0/oiXN6qg="
+  "version": "5.4.2",
+  "srcHash": "sha256-tnF5OvAkIEVpAmePSf4F0T9ocPBJCwePEFHqWGD0Xe8=",
+  "yarnHash": "sha256-qcLjDnKqzvC9dvBLFU4KqFgeE1mWsSI9v/7CYXjqTOc=",
+  "cargoHash": "sha256-BcFpqX2ayh/Jyiw/4QlwZPtEWbEAVdA1rt8O90bHyDQ="
 }

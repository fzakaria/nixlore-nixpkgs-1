From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.haka: remove stale invocation
Date: Mon, 21 Apr 2025 19:36:21 +0000
Message-ID: <400609.patch.9f50990ca534@nixpkgs.nixlore.dev>
In-Reply-To: <400609@nixpkgs.nixlore.dev>
References: <400609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400609/commits/9f50990ca534d721ae27d8df0e6f8b6f3c1f74de
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed with the haka package removal (1eecf7cc)
---
 nixos/tests/all-tests.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a2924622576b..42855e82ff08 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -595,7 +595,6 @@ in
     inherit handleTestOn;
     package = pkgs.hadoop2;
   };
-  haka = handleTest ./haka.nix { };
   haste-server = handleTest ./haste-server.nix { };
   haproxy = handleTest ./haproxy.nix { };
   hardened = handleTest ./hardened.nix { };

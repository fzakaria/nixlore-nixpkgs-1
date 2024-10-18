From: "jakob" <jak.gerhardt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add DrRuhe
Date: Fri, 18 Oct 2024 20:07:55 +0000
Message-ID: <349623.patch.f0de5e610f8b@nixpkgs.nixlore.dev>
In-Reply-To: <349623@nixpkgs.nixlore.dev>
References: <349623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349623/commits/f0de5e610f8b6784886694249676a3520d9a1871
X-GitHub-Login: DrRuhe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5d2d0e1c0e9f..7060678a581d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5743,6 +5743,11 @@
     name = "Dr Perceptron";
     keys = [ { fingerprint = "7E38 89D9 B1A8 B381 C8DE  A15F 95EB 6DFF 26D1 CEB0"; } ];
   };
+  DrRuhe = {
+    name = "Jakob Gerhardt";
+    github = "drruhe";
+    githubId = 29500714;
+  };
   DrSensor = {
     name = "Fahmi Akbar Wildana";
     email = "sensorfied@gmail.com";

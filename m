From: "charB66" <commit.slacked102@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] fix(maintainers): adding myself to the maintainers list
Date: Sun, 30 Jun 2024 13:34:03 +0000
Message-ID: <323585.patch.ec5e22caa4f5@nixpkgs.nixlore.dev>
In-Reply-To: <323585@nixpkgs.nixlore.dev>
References: <323585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323585/commits/ec5e22caa4f513582b4a65f34f3f61c35e22291a
X-GitHub-Login: charB66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7352b09c2db1..315ca839fb23 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3435,6 +3435,12 @@
     name = "ChaosAttractor";
     keys = [ { fingerprint = "A137 4415 DB7C 6439 10EA  5BF1 0FEE 4E47 5940 E125"; } ];
   };
+  charB66 = {
+     name = "Bryan F.";
+     email = "nix.disparate221@passinbox.com";
+     github = "charB66";
+     githubId = 59340663;
+   };
   charlesbaynham = {
     email = "charlesbaynham@gmail.com";
     github = "charlesbaynham";

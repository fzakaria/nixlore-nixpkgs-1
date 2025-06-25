From: "Anna" <me@annahaig.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add teken
Date: Wed, 25 Jun 2025 10:56:25 +0000
Message-ID: <419840.patch.1938eb21186d@nixpkgs.nixlore.dev>
In-Reply-To: <419840@nixpkgs.nixlore.dev>
References: <419840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419840/commits/1938eb21186d98ec6bce4aae3432cb0821347674
X-GitHub-Login: teken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 25f340886351..d849ee934a59 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24719,6 +24719,12 @@
     githubId = 5663576;
     keys = [ { fingerprint = "6F0F D43B 80E5 583E 60FC  51DC 4936 D067 EB12 AB32"; } ];
   };
+  teken = {
+    email = "me@teken.dev";
+    github = "teken";
+    githubId = 1248314;
+    name = "Anna Haig";
+  };
   telotortium = {
     email = "rirelan@gmail.com";
     github = "telotortium";

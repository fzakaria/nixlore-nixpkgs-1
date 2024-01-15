From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] licenses: add Creative Commons Attribution 2.0
Date: Mon, 15 Jan 2024 02:24:27 +0000
Message-ID: <281054.patch.4c6e59f0f814@nixpkgs.nixlore.dev>
In-Reply-To: <281054@nixpkgs.nixlore.dev>
References: <281054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281054/commits/4c6e59f0f814a172c7b5cc3ebb1701be82da5931
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 8dc01e560746..47b7005c561d 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -337,6 +337,11 @@ in mkLicense lset) ({
     fullName = "Creative Commons Attribution 1.0";
   };
 
+  cc-by-20 = {
+    spdxId = "CC-BY-2.0";
+    fullName = "Creative Commons Attribution 2.0";
+  };
+
   cc-by-30 = {
     spdxId = "CC-BY-3.0";
     fullName = "Creative Commons Attribution 3.0";

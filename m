From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add ICU license
Date: Mon, 30 Oct 2023 18:35:14 +0000
Message-ID: <264416.patch.e6a16280464a@nixpkgs.nixlore.dev>
In-Reply-To: <264416@nixpkgs.nixlore.dev>
References: <264416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264416/commits/e6a16280464a620b10cc21f8aa3de052e24eb3dc
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index d9555ca66cb9..360fe6423247 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -595,6 +595,11 @@ in mkLicense lset) ({
     url = "https://old.calculate-linux.org/packages/licenses/iASL";
   };
 
+  icu = {
+    spdxId = "ICU";
+    fullName = "ICU";
+  };
+
   ijg = {
     spdxId = "IJG";
     fullName = "Independent JPEG Group License";

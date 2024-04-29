From: "aviac" <aviac@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/licenses: add radiance
Date: Mon, 29 Apr 2024 08:12:50 +0000
Message-ID: <307683.patch.e9bbad73863d@nixpkgs.nixlore.dev>
In-Reply-To: <307683@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683/commits/e9bbad73863d22a5610edfef413726f3051e1cc1
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index c5d05437efc0..218173de8f25 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1089,6 +1089,11 @@ in mkLicense lset) ({
     url = "https://qwt.sourceforge.io/qwtlicense.html";
   };
 
+  radiance = {
+    fullName = "The Radiance Software License, Version 2.0";
+    url = "https://github.com/LBNL-ETA/Radiance/blob/master/License.txt";
+  };
+
   ruby = {
     spdxId = "Ruby";
     fullName = "Ruby License";

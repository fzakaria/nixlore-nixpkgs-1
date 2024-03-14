From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] lib/license: add NIST-Software
Date: Thu, 14 Mar 2024 21:58:24 +0000
Message-ID: <295997.patch.2bd234747038@nixpkgs.nixlore.dev>
In-Reply-To: <295997@nixpkgs.nixlore.dev>
References: <295997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295997/commits/2bd2347470384860f4a420c0aefe7604e7c3e1e5
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 30ca31ff71f2..ba3dabb3a625 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -894,6 +894,11 @@ in mkLicense lset) ({
     url = "https://raw.githubusercontent.com/netdata/netdata/master/web/gui/v2/LICENSE.md";
   };
 
+  nistSoftware = {
+    spdxId = "NIST-Software";
+    fullName = "NIST Software License";
+  };
+
   nlpl = {
     spdxId = "NLPL";
     fullName = "No Limit Public License";

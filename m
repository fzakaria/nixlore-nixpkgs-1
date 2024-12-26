From: "samfundev" <samdinner@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/licenses: add sfl
Date: Thu, 26 Dec 2024 22:55:38 +0000
Message-ID: <368427.patch.62f3255cd8da@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427/commits/62f3255cd8da5226bbb559252828fae6e26870e4
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index c202d8d07180..301beb4ea4ae 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -1164,6 +1164,13 @@ lib.mapAttrs mkLicense (
       fullName = "Sendmail License";
     };
 
+    sfl = {
+      fullName = "Source First License 1.1";
+      url = "https://gitlab.futo.org/videostreaming/grayjay/-/blob/master/LICENSE.md";
+      free = false;
+      redistributable = true;
+    };
+
     sgi-b-20 = {
       spdxId = "SGI-B-2.0";
       fullName = "SGI Free Software License B v2.0";

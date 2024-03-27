From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] Added more to the readme.
Date: Wed, 27 Mar 2024 04:33:09 +0000
Message-ID: <299409.patch.52eef004c81f@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/52eef004c81f283b796c4372819a46dc4bc7e468
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/README.md | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/lib/network/README.md b/lib/network/README.md
index 6f239caf07a0..ca6c93cf3f16 100644
--- a/lib/network/README.md
+++ b/lib/network/README.md
@@ -11,11 +11,20 @@ It should have the following properties.
 - Safe: Throw early and helpful errors when mistakes are detected.
 - Lazy: Only compute values when necessary.
 
-## Design descisions
-
 ## Tests
 
-Tests are declared in the `tests` directory.
+Tests are declared in `tests.sh`.
+
+## Internal Representation
+
+`IPv4Address`
+
+An attribute set with these values:
+
+- `cidr`: A CIDR.
+- `address`: An IP address.
+- `prefixLength`: A prefix length.
+- `subnetMask`: A subnet mask.
 
 ## Other implementations and references
 

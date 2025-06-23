From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter332: 3.32.2 -> 3.32.4
Date: Mon, 23 Jun 2025 06:26:44 +0000
Message-ID: <419169.patch.54998a364049@nixpkgs.nixlore.dev>
In-Reply-To: <419169@nixpkgs.nixlore.dev>
References: <419169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419169/commits/54998a3640490d5e8859c61113dc6699e86cf296
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_32/data.json | 74 +++++++++----------
 1 file changed, 37 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_32/data.json b/pkgs/development/compilers/flutter/versions/3_32/data.json
index ace17df24812..4c3cb7269f86 100644
--- a/pkgs/development/compilers/flutter/versions/3_32/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_32/data.json
@@ -1,17 +1,17 @@
 {
-  "version": "3.32.2",
-  "engineVersion": "109150893958777c8f2215f6cfd3e89e984e8dea",
+  "version": "3.32.4",
+  "engineVersion": "8cd19e509d6bece8ccd74aef027c4ca947363095",
   "engineSwiftShaderHash": "sha256-ATVcuxqPHqHOWYyO7DoX9LdgUiO3INUi7m9Mc6ccc1M=",
   "engineSwiftShaderRev": "d040a5bab638bf7c226235c95787ba6288bb6416",
   "channel": "stable",
   "engineHashes": {
     "aarch64-linux": {
-      "aarch64-linux": "sha256-l/7p9fPVPIx/CqT4xTUPQLlBU18aZSlimamELMgkAjY=",
-      "x86_64-linux": "sha256-l/7p9fPVPIx/CqT4xTUPQLlBU18aZSlimamELMgkAjY="
+      "aarch64-linux": "sha256-ElR6/eQoPKLZv2KAsCvYVSRSLWdE7Y6/IYUqLl1mVMI=",
+      "x86_64-linux": "sha256-ElR6/eQoPKLZv2KAsCvYVSRSLWdE7Y6/IYUqLl1mVMI="
     },
     "x86_64-linux": {
-      "aarch64-linux": "sha256-6shoelu1oOcTbzXlFcAOsVMF3b/3RZ2vHuMEXvKyzbo=",
-      "x86_64-linux": "sha256-6shoelu1oOcTbzXlFcAOsVMF3b/3RZ2vHuMEXvKyzbo="
+      "aarch64-linux": "sha256-antmPv7bwpEwxxB+NGCXGUIy2XT8XaLK6RSG1l61+KA=",
+      "x86_64-linux": "sha256-antmPv7bwpEwxxB+NGCXGUIy2XT8XaLK6RSG1l61+KA="
     }
   },
   "dartVersion": "3.8.1",
@@ -21,53 +21,53 @@
     "x86_64-darwin": "sha256-S3iGDVLollApke2SnXAcV919qsDTVmz5Gf9fTletr00=",
     "aarch64-darwin": "sha256-haHQks9N1mBIqRsYg9sOLw7ra7gC708gsTWfKxvIK1c="
   },
-  "flutterHash": "sha256-bL+WRW9tOLEXeAwZKgwN4y8Vj6s6FOCUm3JJilLCkY8=",
+  "flutterHash": "sha256-nxrH79Bkk87IhaxIOFuDpWuqBMaOvF4DYzOAF6juIds=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-VW1JzE6NfpGk2WFyPnvgkhlc+/dgkVtfPJ3HLF2SxjM=",
-      "aarch64-linux": "sha256-aNZyIBedC35v2/lePY1UcJYP3Wh0JccPrsABHlhdoOI=",
-      "x86_64-darwin": "sha256-VW1JzE6NfpGk2WFyPnvgkhlc+/dgkVtfPJ3HLF2SxjM=",
-      "x86_64-linux": "sha256-aNZyIBedC35v2/lePY1UcJYP3Wh0JccPrsABHlhdoOI="
+      "aarch64-darwin": "sha256-zMEtjhPTIuD8VNuy6Re3ubFpI9wHMtzms5hDoC1rG6w=",
+      "aarch64-linux": "sha256-L3cNLqE3ZdyAlx2TMPczgCFMcFKcj0C+Bpb+ROuJPsg=",
+      "x86_64-darwin": "sha256-zMEtjhPTIuD8VNuy6Re3ubFpI9wHMtzms5hDoC1rG6w=",
+      "x86_64-linux": "sha256-L3cNLqE3ZdyAlx2TMPczgCFMcFKcj0C+Bpb+ROuJPsg="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-8Jo1dP2uugp75BjQvvgvxnCJI0oyLlClJ2YaaiSkJzs=",
-      "aarch64-linux": "sha256-8Jo1dP2uugp75BjQvvgvxnCJI0oyLlClJ2YaaiSkJzs=",
-      "x86_64-darwin": "sha256-8Jo1dP2uugp75BjQvvgvxnCJI0oyLlClJ2YaaiSkJzs=",
-      "x86_64-linux": "sha256-8Jo1dP2uugp75BjQvvgvxnCJI0oyLlClJ2YaaiSkJzs="
+      "aarch64-darwin": "sha256-1/75JUMyYtzWLBuqoFn2nV4sArT4Md8SDK/Spu3B5QM=",
+      "aarch64-linux": "sha256-1/75JUMyYtzWLBuqoFn2nV4sArT4Md8SDK/Spu3B5QM=",
+      "x86_64-darwin": "sha256-1/75JUMyYtzWLBuqoFn2nV4sArT4Md8SDK/Spu3B5QM=",
+      "x86_64-linux": "sha256-1/75JUMyYtzWLBuqoFn2nV4sArT4Md8SDK/Spu3B5QM="
     },
     "ios": {
-      "aarch64-darwin": "sha256-75DZ9m1yxybk/xP2UMDr/thBtP2q3iOHPakxxHRbIWs=",
-      "aarch64-linux": "sha256-75DZ9m1yxybk/xP2UMDr/thBtP2q3iOHPakxxHRbIWs=",
-      "x86_64-darwin": "sha256-75DZ9m1yxybk/xP2UMDr/thBtP2q3iOHPakxxHRbIWs=",
-      "x86_64-linux": "sha256-75DZ9m1yxybk/xP2UMDr/thBtP2q3iOHPakxxHRbIWs="
+      "aarch64-darwin": "sha256-/P9trh6Xf+9AmmYtXBubscIKc6bNzkS+KWeEFoa+mbE=",
+      "aarch64-linux": "sha256-/P9trh6Xf+9AmmYtXBubscIKc6bNzkS+KWeEFoa+mbE=",
+      "x86_64-darwin": "sha256-/P9trh6Xf+9AmmYtXBubscIKc6bNzkS+KWeEFoa+mbE=",
+      "x86_64-linux": "sha256-/P9trh6Xf+9AmmYtXBubscIKc6bNzkS+KWeEFoa+mbE="
     },
     "linux": {
-      "aarch64-darwin": "sha256-7gGCUYERyMdga0bgxWo2ZCn9yUwIKKBOuzXvNfWS6Bw=",
-      "aarch64-linux": "sha256-7gGCUYERyMdga0bgxWo2ZCn9yUwIKKBOuzXvNfWS6Bw=",
-      "x86_64-darwin": "sha256-VlkWtHFJc8AbzvQbEL8IzXNpkrz4hIR7yK+gRHH1Qtc=",
-      "x86_64-linux": "sha256-VlkWtHFJc8AbzvQbEL8IzXNpkrz4hIR7yK+gRHH1Qtc="
+      "aarch64-darwin": "sha256-VEx14k9wmyCyIm3W5moYtc8UfcgXzT7thbuq2iQD/P0=",
+      "aarch64-linux": "sha256-VEx14k9wmyCyIm3W5moYtc8UfcgXzT7thbuq2iQD/P0=",
+      "x86_64-darwin": "sha256-LFJah8dRZAv118tE5tz3egO8HZyvaSOpe2m89ZdFVBc=",
+      "x86_64-linux": "sha256-LFJah8dRZAv118tE5tz3egO8HZyvaSOpe2m89ZdFVBc="
     },
     "macos": {
-      "aarch64-darwin": "sha256-fonn1C8JJ/Dpid6eyzqgTw5jm4dgdt1KF+sd0d5wRNc=",
-      "aarch64-linux": "sha256-fonn1C8JJ/Dpid6eyzqgTw5jm4dgdt1KF+sd0d5wRNc=",
-      "x86_64-darwin": "sha256-fonn1C8JJ/Dpid6eyzqgTw5jm4dgdt1KF+sd0d5wRNc=",
-      "x86_64-linux": "sha256-fonn1C8JJ/Dpid6eyzqgTw5jm4dgdt1KF+sd0d5wRNc="
+      "aarch64-darwin": "sha256-DMfDO2Yad+XynqkXRZLQbNxwOLRqa5muXwOZZaO9QD8=",
+      "aarch64-linux": "sha256-DMfDO2Yad+XynqkXRZLQbNxwOLRqa5muXwOZZaO9QD8=",
+      "x86_64-darwin": "sha256-DMfDO2Yad+XynqkXRZLQbNxwOLRqa5muXwOZZaO9QD8=",
+      "x86_64-linux": "sha256-DMfDO2Yad+XynqkXRZLQbNxwOLRqa5muXwOZZaO9QD8="
     },
     "universal": {
-      "aarch64-darwin": "sha256-XXktfE+Rx2kj+4PYlWZmfHCRheWDF1K+kCo1McnjZao=",
-      "aarch64-linux": "sha256-jRJ5OLuoV0b/Rd7SpYmyjCL7ED8iWjawvS8ZMAqVowE=",
-      "x86_64-darwin": "sha256-lTudK0BzZznIOAc2bTildCLg0ZeLJX19suhG4ZgH1Eo=",
-      "x86_64-linux": "sha256-M41bQrf1amzW1QGkq37gNgN5zh3v4/+OuBxp4CWUSqI="
+      "aarch64-darwin": "sha256-cBJSCpFaes1CuxklfUBz5DDyWBgyvIErsM2o7v/n+aM=",
+      "aarch64-linux": "sha256-g1rMMDn+3ebyVUZxbSEylsHoVga/q7gIxo6I+x5/YVM=",
+      "x86_64-darwin": "sha256-VGiEjVVww3QckCIYIG0LGR8lwveUJlyQL3EpxqZm+Sg=",
+      "x86_64-linux": "sha256-rTaOj+G/GjjX6rtxlxPSjmR6FQVgwIsohN+1cuIfctc="
     },
     "web": {
-      "aarch64-darwin": "sha256-l6/ZekcmlueBP7DdAuQpjGuYc6MFlMSWW4tnU2PixNU=",
-      "aarch64-linux": "sha256-l6/ZekcmlueBP7DdAuQpjGuYc6MFlMSWW4tnU2PixNU=",
-      "x86_64-darwin": "sha256-l6/ZekcmlueBP7DdAuQpjGuYc6MFlMSWW4tnU2PixNU=",
-      "x86_64-linux": "sha256-l6/ZekcmlueBP7DdAuQpjGuYc6MFlMSWW4tnU2PixNU="
+      "aarch64-darwin": "sha256-u039qEUG8whL1wQFqzruGp8WE+C2G8Kb2ziQJ2R3Rh8=",
+      "aarch64-linux": "sha256-u039qEUG8whL1wQFqzruGp8WE+C2G8Kb2ziQJ2R3Rh8=",
+      "x86_64-darwin": "sha256-u039qEUG8whL1wQFqzruGp8WE+C2G8Kb2ziQJ2R3Rh8=",
+      "x86_64-linux": "sha256-u039qEUG8whL1wQFqzruGp8WE+C2G8Kb2ziQJ2R3Rh8="
     },
     "windows": {
-      "x86_64-darwin": "sha256-zxVV76R80bRqzJaWCBj9RlLkpB4HmX1iTYcdLAbiqT4=",
-      "x86_64-linux": "sha256-zxVV76R80bRqzJaWCBj9RlLkpB4HmX1iTYcdLAbiqT4="
+      "x86_64-darwin": "sha256-NeNqW3Bwj0+83ys7CYoLLC1+2JCL6PatvrrbKsgiRtE=",
+      "x86_64-linux": "sha256-NeNqW3Bwj0+83ys7CYoLLC1+2JCL6PatvrrbKsgiRtE="
     }
   },
   "pubspecLock": {

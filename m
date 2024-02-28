From: "Ghislain PUTOIS" <ghpu@infonie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Insert correct sha256 for vllm 0.3.2
Date: Wed, 28 Feb 2024 13:08:03 +0000
Message-ID: <292084.patch.bf79c805ea67@nixpkgs.nixlore.dev>
In-Reply-To: <292084@nixpkgs.nixlore.dev>
References: <292084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292084/commits/bf79c805ea67b87186cf445c17e7d813a50e6dff
X-GitHub-Login: ghpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 49ad6027ee95..4977a829d4c7 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     owner = "vllm-project";
     repo = pname;
     rev = "v${version}";
-    hash = nixpkgs.lib.fakeSha256;
+    hash = "sha256-ZFwlR8Xnen7FFblwzPJm0k+3iEo2p27QhfRaDfzwbOM=";
   };
 
   # Otherwise it tries to enumerate host supported ROCM gfx archs, and that is not possible due to sandboxing.

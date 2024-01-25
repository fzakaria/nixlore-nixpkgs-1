From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.vllm: add lach to maintainers
Date: Thu, 25 Jan 2024 20:19:46 +0000
Message-ID: <283842.patch.dac6982f9125@nixpkgs.nixlore.dev>
In-Reply-To: <283842@nixpkgs.nixlore.dev>
References: <283842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283842/commits/dac6982f9125e47da274f5827cd46228252157d8
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 59d5b560d7b0..e8127c4caf8b 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -133,7 +133,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/vllm-project/vllm/releases/tag/v${version}";
     homepage = "https://github.com/vllm-project/vllm";
     license = licenses.asl20;
-    maintainers = with maintainers; [ happysalada ];
+    maintainers = with maintainers; [ happysalada lach ];
     broken = !cudaSupport && !rocmSupport;
   };
 }

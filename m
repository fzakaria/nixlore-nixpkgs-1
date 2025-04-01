From: "Daniel Hoherd" <daniel.hoherd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/72] Build requires zip (#19)
Date: Tue, 01 Apr 2025 12:36:50 +0000
Message-ID: <395161.patch.fac3122e6e0f@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/fac3122e6e0fa4aa872b55b2f3c90ee7fec723d8
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/README.md b/README.md
index 659e68b6303b..c39b91164303 100644
--- a/README.md
+++ b/README.md
@@ -116,7 +116,7 @@ You can just open the wfs-tools directory with Visual Studio and build the proje
 
 ### Linux
 ```
-sudo apt-get install git g++ cmake ninja-build pkg-config libfuse-dev
+sudo apt-get install git g++ cmake ninja-build pkg-config libfuse-dev zip
 ```
 
 ### Mac OS X

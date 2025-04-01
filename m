From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/72] `README.md`: Fix instructions for building on MacOS
Date: Tue, 01 Apr 2025 12:37:16 +0000
Message-ID: <395161.patch.091c845b2001@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/091c845b20014b506c3c7da3d509d88da324af4c
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/README.md b/README.md
index 3373667e59d6..20ba93a5d099 100644
--- a/README.md
+++ b/README.md
@@ -141,14 +141,10 @@ sudo apt-get install git g++ cmake ninja-build libfuse-dev zip
 ```
 
 ### Mac OS X
-Currently only LLVM is supported
-Install Xcode command line tools:
-```
-xcode-select --install
-```
+Currently only building with LLVM is supported  
 [Install Homebrew](https://brew.sh/)  
 ```
-brew install cmake ninja llvm macfus
+brew install cmake ninja pkg-config llvm macfuse
 ```
 Build using the installled llvm:
 ```

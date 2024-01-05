From: "faust403" <vl.averkov@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add neutrond to all-packages
Date: Fri, 05 Jan 2024 19:09:15 +0000
Message-ID: <278988.patch.acca58865177@nixpkgs.nixlore.dev>
In-Reply-To: <278988@nixpkgs.nixlore.dev>
References: <278988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278988/commits/acca58865177985bd2297efa11d8617963ddb526
X-GitHub-Login: faust403
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4eeaacd39489..562c9450e8ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -337,6 +337,8 @@ with pkgs;
 
   atomic-swap = callPackage ../applications/blockchains/atomic-swap { };
 
+  neutrond = callPackage ../applications/blockchains/neutron { };
+
   avro-tools = callPackage ../development/tools/avro-tools { };
 
   bacnet-stack = callPackage ../tools/networking/bacnet-stack { };

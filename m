From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] icoextract: set meta.mainProgram
Date: Sun, 19 May 2024 14:28:47 +0000
Message-ID: <312909.patch.0c5ebda70a44@nixpkgs.nixlore.dev>
In-Reply-To: <312909@nixpkgs.nixlore.dev>
References: <312909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312909/commits/0c5ebda70a44b001aa3caf08f1b51ab6ceddd872
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icoextract/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ic/icoextract/package.nix b/pkgs/by-name/ic/icoextract/package.nix
index 99bb229db898..2cb81016e56e 100644
--- a/pkgs/by-name/ic/icoextract/package.nix
+++ b/pkgs/by-name/ic/icoextract/package.nix
@@ -44,5 +44,6 @@ python3Packages.buildPythonApplication rec {
       bryanasdev000
       donovanglover
     ];
+    mainProgram = "icoextract";
   };
 }

From: "RungChungo" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/46] Update default.nix
Date: Sun, 12 Jan 2025 22:48:15 +0000
Message-ID: <373307.patch.843047601634@nixpkgs.nixlore.dev>
In-Reply-To: <373307@nixpkgs.nixlore.dev>
References: <373307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373307/commits/843047601634581f02148d5367992c38af67fac9
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-matrix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coq-matrix/default.nix b/pkgs/development/coq-modules/coq-matrix/default.nix
index be3f69e1ca3e..0d148f99e6f7 100644
--- a/pkgs/development/coq-modules/coq-matrix/default.nix
+++ b/pkgs/development/coq-modules/coq-matrix/default.nix
@@ -9,7 +9,7 @@ mkCoqDerivation {
   owner = "zhengpushi";
   repo = "CoqMatrix";
   inherit version;
-  defaultVersion "1.0.6";
+  defaultVersion = "1.0.6";
   release = {
     "1.0.6".sha256 = "sha256-XsM3fSstvB6GE5OqT7CFro+RWiYEgJsoQ5gXd74VaK0=";
   };

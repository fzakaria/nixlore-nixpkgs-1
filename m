From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] zxpy: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:06 +0000
Message-ID: <346488.patch.07ff3ad93bc2@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/07ff3ad93bc2db545f2dd5f29ef879414d0ae938
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxpy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zx/zxpy/package.nix b/pkgs/by-name/zx/zxpy/package.nix
index 1735a6523b0b..650a220250cb 100644
--- a/pkgs/by-name/zx/zxpy/package.nix
+++ b/pkgs/by-name/zx/zxpy/package.nix
@@ -46,6 +46,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "Shell scripts made simple";
     homepage = "https://github.com/tusharsadhwani/zxpy";
+    changelog = "https://github.com/tusharsadhwani/zxpy/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda ];
     mainProgram = "zxpy";

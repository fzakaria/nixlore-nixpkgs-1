From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfaketime: run tests
Date: Tue, 27 May 2025 15:30:44 +0000
Message-ID: <411442.patch.b968728d60d8@nixpkgs.nixlore.dev>
In-Reply-To: <411442@nixpkgs.nixlore.dev>
References: <411442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411442/commits/b968728d60d85141c818c7077fef0766ed6f65f2
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfaketime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index 9eba7b189c1f..4a48a3881806 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation rec {
 
   nativeCheckInputs = [ perl ];
 
+  doCheck = true;
+
   meta = with lib; {
     description = "Report faked system time to programs without having to change the system-wide time";
     homepage = "https://github.com/wolfcw/libfaketime/";

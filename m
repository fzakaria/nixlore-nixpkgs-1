From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mautrix-signal: drop maintainer niklaskorz, add alyaeanyx
Date: Sat, 12 Apr 2025 15:20:10 +0000
Message-ID: <398166.patch.8147e2958141@nixpkgs.nixlore.dev>
In-Reply-To: <398166@nixpkgs.nixlore.dev>
References: <398166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398166/commits/8147e2958141ec2e87e3b94565f9d9ab0955a513
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-signal/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
index 5f32a8660522..70e87a2a7961 100644
--- a/pkgs/by-name/ma/mautrix-signal/package.nix
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -67,7 +67,7 @@ buildGoModule rec {
     description = "Matrix-Signal puppeting bridge";
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [
-      niklaskorz
+      alyaeanyx
       ma27
     ];
     mainProgram = "mautrix-signal";

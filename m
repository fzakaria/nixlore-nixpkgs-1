From: "Artem Klevtsov" <a.a.klevtsov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] redpanda-connect: nixfmt
Date: Wed, 12 Feb 2025 13:59:19 +0000
Message-ID: <381463.patch.9ca71bb66380@nixpkgs.nixlore.dev>
In-Reply-To: <381463@nixpkgs.nixlore.dev>
References: <381463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381463/commits/9ca71bb6638076dc8a480303bad5c9cb02797d59
X-GitHub-Login: artemklevtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redpanda-connect/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redpanda-connect/package.nix b/pkgs/by-name/re/redpanda-connect/package.nix
index 3ff3410d9c7d..67fbb3550e6f 100644
--- a/pkgs/by-name/re/redpanda-connect/package.nix
+++ b/pkgs/by-name/re/redpanda-connect/package.nix
@@ -24,7 +24,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-blBwp4XEuah+rCj0EuOyK4r/DXd5Hv5A7/Z2W5wPZdE=";
 
-#  doCheck = false;
+  #  doCheck = false;
 
   ldflags = [
     "-s"

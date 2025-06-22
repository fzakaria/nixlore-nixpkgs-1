From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/41] skopeo: add ryan4yin as a maintainer
Date: Sun, 22 Jun 2025 15:15:46 +0000
Message-ID: <419017.patch.72bca305a180@nixpkgs.nixlore.dev>
In-Reply-To: <419017@nixpkgs.nixlore.dev>
References: <419017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419017/commits/72bca305a180af691ff6bf4a5639a8a4dcef21a5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f24dd50d069a0911a19fccaa113a78a8f400d0da)
---
 pkgs/by-name/sk/skopeo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sk/skopeo/package.nix b/pkgs/by-name/sk/skopeo/package.nix
index abdc1c4ebd31..02828a7c159c 100644
--- a/pkgs/by-name/sk/skopeo/package.nix
+++ b/pkgs/by-name/sk/skopeo/package.nix
@@ -92,6 +92,7 @@ buildGoModule rec {
     maintainers = with maintainers; [
       lewo
       developer-guy
+      ryan4yin
     ];
     teams = [ teams.podman ];
     license = licenses.asl20;

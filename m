From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] lazygit: add khaneliman maintainer
Date: Thu, 24 Oct 2024 04:46:06 +0000
Message-ID: <350847.patch.9c172e27eec0@nixpkgs.nixlore.dev>
In-Reply-To: <350847@nixpkgs.nixlore.dev>
References: <350847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350847/commits/9c172e27eec0498777ab0b2c9cdf4428fd33d5f1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazygit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index c9ccf34d2e40..d1fcbdcc7b0e 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -34,6 +34,7 @@ buildGoModule rec {
     maintainers = with maintainers; [
       Br1ght0ne
       equirosa
+      khaneliman
       paveloom
       starsep
     ];

From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp3: add to release-cuda
Date: Tue, 27 May 2025 06:56:14 +0000
Message-ID: <411311.patch.53b62026457b@nixpkgs.nixlore.dev>
In-Reply-To: <411311@nixpkgs.nixlore.dev>
References: <411311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411311/commits/53b62026457bb90b671adbd7311aa1f87473213f
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 356ec5196b69..d2e515556bb7 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -100,6 +100,7 @@ let
       ctranslate2 = linux;
       ffmpeg-full = linux;
       gimp = linux;
+      gimp3 = linux;
       gpu-screen-recorder = linux;
       gst_all_1.gst-plugins-bad = linux;
       lightgbm = linux;

From: "Airradda" <git@airradda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: enable text-to-speech by default
Date: Sun, 04 Feb 2024 23:28:24 +0000
Message-ID: <286389.patch.7bf611f64338@nixpkgs.nixlore.dev>
In-Reply-To: <286389@nixpkgs.nixlore.dev>
References: <286389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286389/commits/7bf611f6433805d32cf319d8e64dc3fb305099a9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0eae86b744f274a19f99d2ced5a0500153b1a0f0)
---
 .../networking/instant-messengers/discord/linux.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index ce94764ed9b1..1d7a64b892a0 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -11,7 +11,7 @@
 , branch
 , withOpenASAR ? false, openasar
 , withVencord ? false, vencord
-, withTTS ? false }:
+, withTTS ? true }:
 
 let
   disableBreakingUpdates = runCommand "disable-breaking-updates.py"

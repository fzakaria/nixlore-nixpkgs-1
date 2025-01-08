From: "Harbiinger" <Harbiinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixed nix file format with nixfmt
Date: Wed, 08 Jan 2025 13:40:03 +0000
Message-ID: <372139.patch.bd60ced1aa0f@nixpkgs.nixlore.dev>
In-Reply-To: <372139@nixpkgs.nixlore.dev>
References: <372139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372139/commits/bd60ced1aa0f949becf13abaab03446d1108acf1
X-GitHub-Login: Harbiinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weektodo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weektodo/package.nix b/pkgs/by-name/we/weektodo/package.nix
index 98b6588d5f38..ae7cb47a3d23 100644
--- a/pkgs/by-name/we/weektodo/package.nix
+++ b/pkgs/by-name/we/weektodo/package.nix
@@ -29,7 +29,7 @@ appimageTools.wrapType2 {
   meta = {
     description = "WeekToDo";
     longDescription = ''
-       WeekToDo is a Free and Open Source Minimalist Weekly Planner and To Do list App focused on privacy. Available for Windows, Mac, Linux or online.
+      WeekToDo is a Free and Open Source Minimalist Weekly Planner and To Do list App focused on privacy. Available for Windows, Mac, Linux or online.
     '';
     homepage = "https://weektodo.me/";
     license = lib.licenses.gpl3Only;

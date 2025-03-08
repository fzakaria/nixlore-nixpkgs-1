From: "Loymdayddaud" <145969603+TheGiraffe3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update endless-sky patch file again
Date: Sat, 08 Mar 2025 12:04:55 +0000
Message-ID: <388189.patch.c0c2a9323e7c@nixpkgs.nixlore.dev>
In-Reply-To: <388189@nixpkgs.nixlore.dev>
References: <388189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388189/commits/c0c2a9323e7c3aac7d265d59470f1a8c7891262c
X-GitHub-Login: TheGiraffe3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endless-sky/fixes.patch | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/en/endless-sky/fixes.patch b/pkgs/by-name/en/endless-sky/fixes.patch
index 7bf1810345d2..e01b1102b49e 100644
--- a/pkgs/by-name/en/endless-sky/fixes.patch
+++ b/pkgs/by-name/en/endless-sky/fixes.patch
@@ -51,7 +51,6 @@ index de27023e..4225051f 100644
 +
 +	resources = "%NIXPKGS_RESOURCES_PATH%";
 +
-	}
  	dataPath = resources + "data/";
  	imagePath = resources + "images/";
  	soundPath = resources + "sounds/";

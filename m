From: "Loymdayddaud" <145969603+TheGiraffe3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update endless-sky patch file
Date: Sat, 08 Mar 2025 12:04:54 +0000
Message-ID: <388189.patch.feeba4c09240@nixpkgs.nixlore.dev>
In-Reply-To: <388189@nixpkgs.nixlore.dev>
References: <388189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388189/commits/feeba4c09240c25b8603974e78955f947ed8a40a
X-GitHub-Login: TheGiraffe3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endless-sky/fixes.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/endless-sky/fixes.patch b/pkgs/by-name/en/endless-sky/fixes.patch
index 07b6115cd313..7bf1810345d2 100644
--- a/pkgs/by-name/en/endless-sky/fixes.patch
+++ b/pkgs/by-name/en/endless-sky/fixes.patch
@@ -48,10 +48,10 @@ index de27023e..4225051f 100644
 -		if(!resources.has_parent_path() || resources.parent_path() == resources)
 -			throw runtime_error("Unable to find the resource directories!");
 -		resources = resources.parent_path();
--	}
 +
 +	resources = "%NIXPKGS_RESOURCES_PATH%";
 +
+	}
  	dataPath = resources + "data/";
  	imagePath = resources + "images/";
  	soundPath = resources + "sounds/";

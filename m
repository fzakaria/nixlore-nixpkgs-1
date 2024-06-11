From: "Thom" <136716995+thom-cameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ardour: add to vst plugin search path
Date: Tue, 11 Jun 2024 09:36:28 +0000
Message-ID: <319029.patch.d66d7578a797@nixpkgs.nixlore.dev>
In-Reply-To: <319029@nixpkgs.nixlore.dev>
References: <319029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319029/commits/d66d7578a7977894abc6a04d8e5d509ec4ebdc36
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/ardour/default-plugin-search-paths.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/ardour/default-plugin-search-paths.patch b/pkgs/applications/audio/ardour/default-plugin-search-paths.patch
index 8cd3118b9573..68d67ce8b9bc 100644
--- a/pkgs/applications/audio/ardour/default-plugin-search-paths.patch
+++ b/pkgs/applications/audio/ardour/default-plugin-search-paths.patch
@@ -21,7 +21,7 @@ index a572ed55dd..3dd6c2fda6 100644
  		lxvst_path = "/usr/local/lib64/lxvst:/usr/local/lib/lxvst:/usr/lib64/lxvst:/usr/lib/lxvst:"
  			"/usr/local/lib64/linux_vst:/usr/local/lib/linux_vst:/usr/lib64/linux_vst:/usr/lib/linux_vst:"
 -			"/usr/lib/vst:/usr/local/lib/vst";
-+			"/usr/lib/vst:/usr/local/lib/vst:"
++			"/usr/lib/vst:/usr/local/lib/vst:$HOME/.nix-profile/lib/vst:"
 +			"$HOME/.lxvst:$HOME/.nix-profile/lib/lxvst:/run/current-system/sw/lib/lxvst:/etc/profiles/per-user/$USER/lib/lxvst";
  	}
  

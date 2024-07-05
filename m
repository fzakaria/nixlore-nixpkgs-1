From: "Martin Wimpress" <martin@wimpress.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] wavebox: update comment about libvaSupport
Date: Fri, 05 Jul 2024 13:42:30 +0000
Message-ID: <324822.patch.1aac26e5a585@nixpkgs.nixlore.dev>
In-Reply-To: <324822@nixpkgs.nixlore.dev>
References: <324822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324822/commits/1aac26e5a58529200a5a99740ef4cee45b8aa3f4
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/wavebox/default.nix          | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
index a398431dbec2..828c80747849 100644
--- a/pkgs/applications/networking/instant-messengers/wavebox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
@@ -27,7 +27,8 @@
 
 , gsettings-desktop-schemas
 
-# For video acceleration via VA-API (--enable-features=VaapiVideoDecoder)
+# Allow video acceleration via VA-API to be disabled on systems where is doesn't
+# work reliably (--enable-features=VaapiVideoDecoder)
 , libvaSupport ? true, libva
 
 # For Vulkan support (--enable-features=Vulkan)

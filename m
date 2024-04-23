From: "Jacek Generowicz" <jacg@my-post-office.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Update nixos/doc/manual/release-notes/rl-2405.section.md
Date: Tue, 23 Apr 2024 09:40:34 +0000
Message-ID: <306235.patch.835a004d22bc@nixpkgs.nixlore.dev>
In-Reply-To: <306235@nixpkgs.nixlore.dev>
References: <306235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306235/commits/835a004d22bc120093c6b42d1b600fdfb9207918
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btrbk module -> services.btrbk

Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 nixos/doc/manual/release-notes/rl-2405.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 249e055768b5..6f2ad2f5c8f5 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -616,7 +616,7 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
   disabled by default, and the log rotation timer has been removed.
   The nginx virtualhost option is now of the `vhost-options` type.
 
-- `btrbk` module now automatically selects and provides required compression
+- `services.btrbk` now automatically selects and provides required compression
   program depending on the configured `stream_compress` option. Since this
   replaces the need for the `extraPackages` option, this option will be
   deprecated in future releases.

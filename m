From: "Arnaud Venturi" <github@toadjaune.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix documentation typo in user mgmt manual page
Date: Sat, 07 Dec 2024 17:40:34 +0000
Message-ID: <362887.patch.85b2760359fb@nixpkgs.nixlore.dev>
In-Reply-To: <362887@nixpkgs.nixlore.dev>
References: <362887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362887/commits/85b2760359fb547c01b10902e868fb85fd0a84bb
X-GitHub-Login: toadjaune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/user-mgmt.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/user-mgmt.chapter.md b/nixos/doc/manual/configuration/user-mgmt.chapter.md
index 2edca78f4a38..89604941bf11 100644
--- a/nixos/doc/manual/configuration/user-mgmt.chapter.md
+++ b/nixos/doc/manual/configuration/user-mgmt.chapter.md
@@ -122,7 +122,7 @@ The primary benefit of this is to remove a dependency on perl.
 This is experimental.
 :::
 
-Like systemd-sysusers, Userborn adoesn't depend on Perl but offers some more
+Like systemd-sysusers, Userborn doesn't depend on Perl but offers some more
 advantages over systemd-sysusers:
 
 1. It can create "normal" users (with a GID >= 1000).

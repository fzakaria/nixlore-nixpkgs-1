From: "0Supa" <supa.codes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] chatterino2: add supa as maintainer
Date: Wed, 03 Apr 2024 17:18:14 +0000
Message-ID: <301301.patch.756672d10647@nixpkgs.nixlore.dev>
In-Reply-To: <301301@nixpkgs.nixlore.dev>
References: <301301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301301/commits/756672d106479410e71e8f8db16f34d9d4804f71
X-GitHub-Login: Julia-Roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/chatterino2/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
index cb5ec32d8421..8ad75c483737 100644
--- a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
+++ b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/Chatterino/chatterino2/blob/master/CHANGELOG.md";
     license = licenses.mit;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ rexim ];
+    maintainers = with maintainers; [ rexim supa ];
   };
 }

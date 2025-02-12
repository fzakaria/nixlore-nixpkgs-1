From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/66] nixos/3proxy: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:21:02 +0000
Message-ID: <381524.patch.5e0b4d511f85@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/5e0b4d511f8574827282cf7b52011ca22d3433cf
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/3proxy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
index e15abb63aec4..aa76e57417fb 100644
--- a/nixos/modules/services/networking/3proxy.nix
+++ b/nixos/modules/services/networking/3proxy.nix
@@ -40,7 +40,7 @@ in
           test2:CR:$1$rkpibm5J$Aq1.9VtYAn0JrqZ8M.1ME.
         ```
 
-        You can generate md5-crypted passwords via https://unix4lyfe.org/crypt/
+        You can generate md5-crypted passwords via <https://unix4lyfe.org/crypt/>
         Note that htpasswd tool generates incompatible md5-crypted passwords.
         Consult [documentation](https://github.com/z3APA3A/3proxy/wiki/How-To-%28incomplete%29#USERS) for more information.
       '';

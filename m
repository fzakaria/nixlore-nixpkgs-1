From: "Silvan Mosberger" <nca@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] A change
Date: Sat, 02 Nov 2024 20:47:57 +0000
Message-ID: <353213.patch.34d2e937c2d6@nixpkgs.nixlore.dev>
In-Reply-To: <353213@nixpkgs.nixlore.dev>
References: <353213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353213/commits/34d2e937c2d613fcc936f810fe2c537852d21083
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/default.nix b/default.nix
index faed7e263540..8c7dd3788f88 100644
--- a/default.nix
+++ b/default.nix
@@ -1,5 +1,7 @@
 let requiredVersion = import ./lib/minver.nix; in
 
+
+
 if ! builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.nixVersion == 1 then
 
   abort ''

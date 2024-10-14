From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galaxy-buds-client: mark package as broken
Date: Mon, 14 Oct 2024 12:16:05 +0000
Message-ID: <348520.patch.9e77b927707b@nixpkgs.nixlore.dev>
In-Reply-To: <348520@nixpkgs.nixlore.dev>
References: <348520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348520/commits/9e77b927707b7561a8ed250c5ce559fcee292eaa
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/galaxy-buds-client/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/galaxy-buds-client/default.nix b/pkgs/applications/audio/galaxy-buds-client/default.nix
index a1ac12d00757..fc95d9979e06 100644
--- a/pkgs/applications/audio/galaxy-buds-client/default.nix
+++ b/pkgs/applications/audio/galaxy-buds-client/default.nix
@@ -65,5 +65,6 @@ buildDotnetModule rec {
     license = licenses.gpl3;
     maintainers = [ maintainers.icy-thought ];
     platforms = platforms.linux;
+    broken = true;
   };
 }

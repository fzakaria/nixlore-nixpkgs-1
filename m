From: "Andreas Zweili" <andreas@zweili.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] torq: add comment about missing source
Date: Sat, 23 Nov 2024 10:39:30 +0000
Message-ID: <358383.patch.a8ff89969f94@nixpkgs.nixlore.dev>
In-Reply-To: <358383@nixpkgs.nixlore.dev>
References: <358383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358383/commits/a8ff89969f9461a0ad7173441c0439e232a5f125
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torq/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/to/torq/package.nix b/pkgs/by-name/to/torq/package.nix
index a99c92d01a46..a3848af9de52 100644
--- a/pkgs/by-name/to/torq/package.nix
+++ b/pkgs/by-name/to/torq/package.nix
@@ -9,6 +9,8 @@ let
   pname = "torq";
   version = "0.18.19";
 
+  # This specific tag doesn't exist anymore on Github and the newer tags don't
+  # contain the source anymore.
   src = fetchFromGitHub {
     owner = "lncapital";
     repo = pname;

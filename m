From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/strings: order documented cmakeOptionType inputs correctly
Date: Thu, 13 Mar 2025 19:19:49 +0000
Message-ID: <389607.patch.f9fbbe20a55c@nixpkgs.nixlore.dev>
In-Reply-To: <389607@nixpkgs.nixlore.dev>
References: <389607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389607/commits/f9fbbe20a55c53b776f357c96157d0efdc046124
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function is defined to take type, feature and value, but the
documented order was feature, type, value.
---
 lib/strings.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index b2808b6693f4..cd0027e1a165 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -2115,6 +2115,9 @@ rec {
     `feature`
     : The feature to be set
 
+    `feature`
+    : The feature to be set
+
     `value`
     : The desired value
 

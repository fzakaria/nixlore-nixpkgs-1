From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/kernel-generic: add linux_rt_6_6
Date: Tue, 28 May 2024 09:38:59 +0000
Message-ID: <315307.patch.7ee58e38d3a9@nixpkgs.nixlore.dev>
In-Reply-To: <315307@nixpkgs.nixlore.dev>
References: <315307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315307/commits/7ee58e38d3a9bf3c0a2b116c9d93d20bb525ec02
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed while reviewing #315121.
---
 nixos/tests/kernel-generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
index 11a3bf80c15e..6a8633808702 100644
--- a/nixos/tests/kernel-generic.nix
+++ b/nixos/tests/kernel-generic.nix
@@ -37,6 +37,7 @@ let
       linux_rt_5_10
       linux_rt_5_15
       linux_rt_6_1
+      linux_rt_6_6
       linux_libre
 
       linux_testing;

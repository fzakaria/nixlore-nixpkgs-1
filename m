From: "Jade Lovelace" <jadel@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .git-blame-ignore-revs: add missing treewide format
Date: Fri, 04 Apr 2025 18:48:16 +0000
Message-ID: <396089.patch.29b4bd39acb5@nixpkgs.nixlore.dev>
In-Reply-To: <396089@nixpkgs.nixlore.dev>
References: <396089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396089/commits/29b4bd39acb5a0a7bfa9bf4d5d99be08aa473c07
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index bfd399101269..86cc57ffdb5d 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -251,3 +251,6 @@ fd14c067813572afc03ddbf7cdedc3eab5a59954
 
 # treewide format of all Nix files
 374e6bcc403e02a35e07b650463c01a52b13a7c8 # !autorebase nix-shell --run treefmt
+
+# treewide format of inactive Nix files (https://github.com/NixOS/nixpkgs/pull/364000)
+9798dad2afacacb4cfdce8dfed1493e3d4c08457

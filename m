From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] .git-blame-ignore-revs: add amazon-image reformatting
Date: Mon, 23 Sep 2024 11:11:29 +0000
Message-ID: <343939.patch.7469ae19a92c@nixpkgs.nixlore.dev>
In-Reply-To: <343939@nixpkgs.nixlore.dev>
References: <343939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343939/commits/7469ae19a92cf401c89bff59ab4c8a306490168d
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 4714b843f203..d6188193d5eb 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -189,3 +189,6 @@ ce21e97a1f20dee15da85c084f9d1148d84f853b
 
 # percona: apply nixfmt
 8d14fa2886fec877690c6d28cfcdba4503dbbcea
+
+# nixos/amazon-image: reformat with nixfmt
+e657cb00615089d77a86f69264fa161649502f1d

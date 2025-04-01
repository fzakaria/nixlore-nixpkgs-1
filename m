From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/72] update wfs: fix bug when trying to access non existing file in directory
Date: Tue, 01 Apr 2025 12:37:06 +0000
Message-ID: <395161.patch.e06d8d01530c@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/e06d8d01530c58af942a71a8942885e339802418
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfslib | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/wfslib b/wfslib
index fc62c3e97a43..cd283b4bada4 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit fc62c3e97a437c2dfe2a01cb52f93bd82abfc5f8
+Subproject commit cd283b4bada48f823049f8e49b9c381eb80e1291

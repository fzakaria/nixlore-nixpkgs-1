From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Eclipse update automation
Date: Thu, 03 Apr 2025 22:06:09 +0000
Message-ID: <395242.c2777099080@nixpkgs.nixlore.dev>
In-Reply-To: <395242@nixpkgs.nixlore.dev>
References: <395242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395242#issuecomment-2777099080
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to work 

```
diff --git a/pkgs/applications/editors/eclipse/eclipses.json b/pkgs/applications/editors/eclipse/eclipses.json
index b1bec5fa677f..c0723a46484f 100644
--- a/pkgs/applications/editors/eclipse/eclipses.json
+++ b/pkgs/applications/editors/eclipse/eclipses.json
@@ -1,89 +1,89 @@
 {
   "platform_major": "4",
-  "platform_minor": "34",
-  "year": "2024",
-  "month": "12",
-  "buildmonth": "11",
-  "dayHourMinute": "201800",
+  "platform_minor": "35",
+  "year": "2025",
+  "month": "03",
+  "buildmonth": "02",
+  "dayHourMinute": "280140",
   "eclipses": {
```

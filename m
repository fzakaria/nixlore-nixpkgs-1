From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.34.121 -> 4.35.126
Date: Mon, 27 Nov 2023 16:29:38 +0000
Message-ID: <270440.c1828180820@nixpkgs.nixlore.dev>
In-Reply-To: <270440@nixpkgs.nixlore.dev>
References: <270440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270440#issuecomment-1828180820
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amaxine Oh yeah, I think it's just a side effect. Comparing the logs before and after this change, I notice:

```diff
+[11/27/23, 17:02:03:365] info: Boots up new service worker version 
 {
   "scriptUrl": "https://app.slack.com/service-worker.js",
   "scope": "https://app.slack.com/",
   "renderProcessId": 4,
-  "versionId": 3
+  "versionId": 4
 }
```

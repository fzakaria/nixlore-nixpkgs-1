From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_google-chrome_136.0.7103.59_=E2=86=92_136.0?= =?utf-8?q?.7103.113?=
Date: Tue, 20 May 2025 04:28:00 +0000
Message-ID: <407502.c2892902269@nixpkgs.nixlore.dev>
In-Reply-To: <407502@nixpkgs.nixlore.dev>
References: <407502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407502#issuecomment-2892902269
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @samuela, so could you add google-chrome to the list? 

The problem with r-ryantm is that it runs update script once a week. Suppose it runs today, but there's no update, but an update would be released tomorrow. It will run the update script again next week. This 1 week interval in very long for a package as delicate as CVE prone as a browser. 

Nixpkgs-upkeep has an interval of 12 hrs, which should be fine for google-chrome

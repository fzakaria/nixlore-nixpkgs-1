From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_google-chrome_136.0.7103.59_=E2=86=92_136.0?= =?utf-8?q?.7103.113?=
Date: Sun, 18 May 2025 09:16:59 +0000
Message-ID: <407502.c2888877877@nixpkgs.nixlore.dev>
In-Reply-To: <407502@nixpkgs.nixlore.dev>
References: <407502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407502#issuecomment-2888877877
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you use this package yourself?

I do use this package. It's just that I don't necessarily get a notification when an update is available (I probably need to setup an RSS feed that notifies me on Matrix/Telegram).

> Are you sure the update script works?

It works at least in my knowledge and both of us maintainers use it to update the package. Not sure what's wrong with ryantm running it though. I'll have to take a look. 

> nixpkgs-upkeep doesn't actually check if a build has succeeded

We build it before merging. So that's not necessarily a problem. And this package (just patching the binaries) is very much unlikely to break if hashes are updated properly with update script.

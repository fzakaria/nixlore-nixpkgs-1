From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-cursor_0.45.11_=E2=86=92_0.46.8?=
Date: Fri, 07 Mar 2025 18:38:37 +0000
Message-ID: <386176.c2707158108@nixpkgs.nixlore.dev>
In-Reply-To: <386176@nixpkgs.nixlore.dev>
References: <386176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386176#issuecomment-2707158108
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@sarahec](https://github.com/sarahec) You can use this URL: https://anysphere-binaries.s3.us-east-1.amazonaws.com/production/client/linux/x64/appimage/Cursor-0.46.9-3395357a4ee2975d5d03595e7607ee84e3db0f2c.deb.glibc2.25-x86_64.AppImage that I got from https://github.com/oslook/cursor-ai-downloads
> 
> I still can't install it though as it seems that the internal structure of the AppImage has changed.

Hi Dan,

That's a Debian package repacked as an AppImage and, as you noticed, they layout is different.

I have a pair of emails into Cursor support to see if we can get access to download from the build system (as we had been doing). This would let us use the standard AppImage files again.

If not, I'll have to investigate working from the debian app images (and find out a way to fit the cursor update api into nixpkgs).

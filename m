From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.05] Firefox 120.0b9 and buildMozillaMach include path hack for dbus-1
Date: Sun, 12 Nov 2023 12:16:08 +0000
Message-ID: <266750.c1807109484@nixpkgs.nixlore.dev>
In-Reply-To: <266750@nixpkgs.nixlore.dev>
References: <266750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266750#issuecomment-1807109484
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, is this path hack a way to make Dolphin and other file managers compatible with Firefox?

Since that might solve the issue that the default Firefox in the Plasma ISO + installation has to use the GTK file manager, that looks outdated and lacks a lot of features. 

I did a quick look on duckduckgo, and it seems like this **path hack for dbus-1** does exactly this?

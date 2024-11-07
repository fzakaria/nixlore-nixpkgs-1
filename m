From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cantata: pin to ffmpeg_6; move to by-name; mark darwin as badPlatform
Date: Thu, 07 Nov 2024 00:43:52 +0000
Message-ID: <353982.c2461091212@nixpkgs.nixlore.dev>
In-Reply-To: <353982@nixpkgs.nixlore.dev>
References: <353982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353982#issuecomment-2461091212
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that worked for triggering the build, but it indeed has a qt build error on darwin:
```bash
/tmp/nix-build-cantata-2.5.0.drv-0/source/3rdparty/solid-lite/ifaces/device.cpp:23:10: fatal error: 'QDBusConnection' file not found
       > #include <QDBusConnection>

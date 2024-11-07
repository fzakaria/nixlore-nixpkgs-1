From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cantata: pin to ffmpeg_6; move to by-name; mark darwin as badPlatform
Date: Thu, 07 Nov 2024 00:27:29 +0000
Message-ID: <353982.c2461075986@nixpkgs.nixlore.dev>
In-Reply-To: <353982@nixpkgs.nixlore.dev>
References: <353982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353982#issuecomment-2461075986
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @khaneliman I just see udisk2 is only an optional dependecy. I think it may only work on linux.

Upstream notes:
>Supports Linux, macOS, Windows, and Haiku. NOTE: Only Linux actively supported as of 2.3.3

They are also an archived repo, so I guess I wouldn't worry about it. Sorry for the hassle. I can try kicking off another build with latest push, though.

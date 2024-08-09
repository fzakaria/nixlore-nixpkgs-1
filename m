From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix darwin build for system ffmpeg 7
Date: Fri, 09 Aug 2024 11:36:18 +0000
Message-ID: <333425.c2277750281@nixpkgs.nixlore.dev>
In-Reply-To: <333425@nixpkgs.nixlore.dev>
References: <333425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333425#issuecomment-2277750281
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I meant to look deeper into the Chromium build system but haven’t yet got around to it. In particular I’m wondering if there’s other libraries that are unbundled on Linux that are still getting vendored on macOS.

This should still be an improvement on the status quo if we can’t find a nicer way to hook up the existing machinery though.

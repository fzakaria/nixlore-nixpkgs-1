From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fehlstart: unstable-2016-05-23 -> 0.5-unstable-2025-01-12
Date: Sun, 13 Jul 2025 00:57:14 +0000
Message-ID: <424479.c3066308916@nixpkgs.nixlore.dev>
In-Reply-To: <424479@nixpkgs.nixlore.dev>
References: <424479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424479#issuecomment-3066308916
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`<gio/gdesktopappinfo.h>` is not available on darwin.
Upsteam doesn't have any logic handling this.
It never mentions MacOS/Darwin/Apple/OSX anywhere in the project, so I assume it doesn't support it.

Before this PR, the package never built on darwin because `keybinder` is marked as unsupported on darwin.

So I just set platforms to linux-only.

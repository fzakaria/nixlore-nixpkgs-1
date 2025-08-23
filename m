From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cubiomes-viewer: add darwin support
Date: Sat, 23 Aug 2025 20:40:09 +0000
Message-ID: <424754.c3217384044@nixpkgs.nixlore.dev>
In-Reply-To: <424754@nixpkgs.nixlore.dev>
References: <424754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424754#issuecomment-3217384044
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Notably the app has no icon, and no defined app name, etc. However this seems to be a consequence of the lack of Qt5 config from source, rather than something nix specific.

The [latest release](https://github.com/Cubitect/cubiomes-viewer/releases/tag/4.1.2) has a `.dmg` file which contains a `cubiomes-viewer.app` bundle which doesn't have an icon either. And it doesn't even run for me: first because of `com.apple.quarantine`, later because it didn't have a Cocoa Qt plugin.

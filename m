From: "boatboatboatboat" <boatboatboatboat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winetricks: not working on WoW64 wine build, detection mechanism fails due to wrapper scripts
Date: Sun, 30 Mar 2025 18:10:47 +0000
Message-ID: <338367.c2764680918@nixpkgs.nixlore.dev>
In-Reply-To: <338367@nixpkgs.nixlore.dev>
References: <338367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338367#issuecomment-2764680918
X-GitHub-Login: boatboatboatboat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream issue https://github.com/Winetricks/winetricks/issues/2183

upstream issue closed with PR merged: https://github.com/Winetricks/winetricks/pull/2318

It's a generic fix for wrappers where you set env vars `WINE_BIN` and `WINESERVER_BIN` to skip the arch check, but it might take a while for them to make a release tag for a build with said commit

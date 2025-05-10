From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q2pro: 0-unstable-2025-04-27 -> 0-unstable-2025-05-03
Date: Sat, 10 May 2025 17:46:13 +0000
Message-ID: <405852.r2831004293@nixpkgs.nixlore.dev>
In-Reply-To: <405852@nixpkgs.nixlore.dev>
References: <405852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405852#pullrequestreview-2831004293
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to run on aarch64-darwin:
```
Using video driver: sdl
Couldn't create SDL window: Invalid window
Falling back to failsafe config
Couldn't create SDL window: Invalid window
********************
FATAL: Couldn't initialize refresh: Couldn't create SDL window: Invalid window
********************
```

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] qt6.wrapQtAppsHook: propagate qtwayland, qtbase; qt6.wrapQtAppsNoGuiHook: init
Date: Fri, 09 Aug 2024 14:42:29 +0000
Message-ID: <333012.c2278109954@nixpkgs.nixlore.dev>
In-Reply-To: <333012@nixpkgs.nixlore.dev>
References: <333012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333012#issuecomment-2278109954
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replying to @NickCao's comment from https://github.com/NixOS/nixpkgs/pull/269674#issuecomment-1826351202 here, since their request was addressed here:

> This was intentionally removed to reduce the closure size of cli only qt programs, but in the long run it looked like a bad idea. Maybe we can have a `wrapQtClisHook` for that particular usecase?

How many packages are we aware of that need Qt wrapping and don't want this closure size addition? I can't even imagine why a project would choose to develop with Qt a CLI command if it doesn't need xcb / wayland support at all.

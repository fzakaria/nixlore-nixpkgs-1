From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron: Bump default version to v30
Date: Fri, 07 Jun 2024 22:44:10 +0000
Message-ID: <309248.c2155663340@nixpkgs.nixlore.dev>
In-Reply-To: <309248@nixpkgs.nixlore.dev>
References: <309248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309248#issuecomment-2155663340
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested starting [`element-desktop` with `electron_30`](https://github.com/NixOS/nixpkgs/pull/317579) under wayland (sway) and it works fine, looks like it uses [`--ozone-platform-hint=auto`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/instant-messengers/element/element-desktop.nix#L109). Notably, [electron 30.0.3](https://github.com/electron/electron/releases/tag/v30.0.3) [bumped chromium](https://github.com/electron/electron/pull/42020) to version `124.0.6367.119`.

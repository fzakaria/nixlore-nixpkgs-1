From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: 1.11.89 -> 1.11.91
Date: Mon, 27 Jan 2025 22:53:18 +0000
Message-ID: <377353.r2576714719@nixpkgs.nixlore.dev>
In-Reply-To: <377353@nixpkgs.nixlore.dev>
References: <377353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377353#pullrequestreview-2576714719
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, part of moving the `element-*` packages to `pkgs/by-name` was that we now have two pin files... `pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix`.

It's possible to update both with:
```
nix-update --build --commit --use-update-script element-desktop
```

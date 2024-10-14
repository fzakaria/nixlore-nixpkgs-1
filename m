From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 14 Oct 2024 18:27:38 +0000
Message-ID: <285660.c2411961311@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-2411961311
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few months ago drivers with major version 4 got released. However some tablets [are not compatible with v4](https://aur.archlinux.org/packages/xppenlinux-v3#comment-977654), so we should definitely keep the current v3 driver.

Based on the previous v3 deco and g430 drivers, I packaged a working v4 driver in https://github.com/NixOS/nixpkgs/pull/347984 (tested by @HangedFool, I don't have a hardware for it), however it is not as polished as this PR but should be a decent starting point.

It would be nice to add the v4 package in this PR, but I totally understand if you don't have the capacity for it, it can be done later. At least we should make the v3 package in this PR future proof by renaming it to `xppen_3` to avoid making aliases in the future that might confuse/annoy users.

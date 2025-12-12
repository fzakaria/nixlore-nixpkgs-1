From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/windowManager.*: remove with lib, add package option
Date: Fri, 12 Dec 2025 05:09:08 +0000
Message-ID: <406398.c3644937495@nixpkgs.nixlore.dev>
In-Reply-To: <406398@nixpkgs.nixlore.dev>
References: <406398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406398#issuecomment-3644937495
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on a related note: why does Xmonad of all things has systemd-cat in [its session](https://github.com/NixOS/nixpkgs/blob/6d8ef853bddeec86351adc5a02150a5bd4d0381e/nixos/modules/services/x11/window-managers/xmonad.nix#L225)?

From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: add udevCheckHook
Date: Fri, 23 May 2025 13:13:46 +0000
Message-ID: <409564.c2904384084@nixpkgs.nixlore.dev>
In-Reply-To: <409564@nixpkgs.nixlore.dev>
References: <409564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409564#issuecomment-2904384084
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should [uhk-udev-rules](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/uh/uhk-udev-rules/package.nix) also include this hook? I see mentions of AppImage causing issues, but for UHK there's a separate package that's also added via [`hardware.keyboard.uhk.enable`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/keyboard/uhk.nix).

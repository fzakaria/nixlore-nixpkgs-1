From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monado: unstable-2024-01-02 -> 24.0.0
Date: Sat, 17 Aug 2024 02:34:07 +0000
Message-ID: <318203.c2294573172@nixpkgs.nixlore.dev>
In-Reply-To: <318203@nixpkgs.nixlore.dev>
References: <318203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318203#issuecomment-2294573172
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am sure #295107 would just need to add its library to LD_LIBRARY_PATH (or perhaps even RPATH) to make it work then :D

Oh! Nice to hear that! I updated the package to use the latest release of basalt, so I guess we would just need to make a simple module to add it to `LD_LIBRARY_PATH` like in https://github.com/NixOS/nixpkgs/blob/cd7b95ee3725af7113bacbce91dd6549cee58ca5/nixos/modules/system/boot/timesyncd.nix#L58, right?

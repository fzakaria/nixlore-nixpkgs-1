From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: look for files in `targetOffset`
Date: Wed, 22 Nov 2023 17:50:16 +0000
Message-ID: <267550.rc1402477243@nixpkgs.nixlore.dev>
In-Reply-To: <267550.rc1393422481@nixpkgs.nixlore.dev>
References: <267550@nixpkgs.nixlore.dev> <267550.rc1393422481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267550#discussion_r1402477243
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix

Possibly caused by https://github.com/NixOS/nixpkgs/pull/264903 or https://github.com/NixOS/nixpkgs/pull/264965

These https://github.com/NixOS/nixpkgs/blob/ba1a718f343b934a5285ca12853a2df41d72465b/pkgs/development/libraries/qt-5/5.15/default.nix#L366-L377 are really fragile


Maybe https://github.com/NixOS/nixpkgs/pull/220518 would help

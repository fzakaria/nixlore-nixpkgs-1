From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland-activewindow: 1.0.2 -> 1.0.3
Date: Mon, 13 May 2024 07:52:18 +0000
Message-ID: <310874.c2106886599@nixpkgs.nixlore.dev>
In-Reply-To: <310874@nixpkgs.nixlore.dev>
References: <310874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310874#issuecomment-2106886599
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Dropped the patch that was redundant due to upstream refreshing the 1.0.3 tag.
- Updated via plain `nix-update`, resulting binary working fine in Hyprland 0.39:
```
 /nix/store/f96gddlg31g74nrqcc62y31gsyw1ylji-hyprland-activewindow-1.0.3/bin/hyprland-activewindow _
[{"initial_title":"Alacritty","name":"HDMI-A-1","title":"Alacritty"}]
[{"initial_title":"Alacritty","name":"HDMI-A-1","title":"Alacritty"}]
```

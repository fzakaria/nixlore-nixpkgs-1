From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: Unable to screenshare on Wayland
Date: Sat, 06 Jan 2024 23:55:49 +0000
Message-ID: <277230.c1879882366@nixpkgs.nixlore.dev>
In-Reply-To: <277230@nixpkgs.nixlore.dev>
References: <277230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277230#issuecomment-1879882366
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it looks like the fixes for screen sharing were included in [v1.3.0](https://github.com/hyprwm/xdg-desktop-portal-hyprland/releases/tag/v1.3.0), so this should be resolved in nixpkgs with https://github.com/NixOS/nixpkgs/pull/278784

From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.38.1 -> 0.39.1
Date: Wed, 17 Apr 2024 09:04:09 +0000
Message-ID: <304725.c2060764874@nixpkgs.nixlore.dev>
In-Reply-To: <304725@nixpkgs.nixlore.dev>
References: <304725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304725#issuecomment-2060764874
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wlroots-hyprland is built statically and only used in hyprland, why not just build from [submodule](https://github.com/hyprwm/Hyprland/tree/main/subprojects)?

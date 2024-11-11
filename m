From: "clushie" <clushie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: satty segfaults after updating nixpkgs
Date: Mon, 11 Nov 2024 12:33:26 +0000
Message-ID: <354080.c2468072859@nixpkgs.nixlore.dev>
In-Reply-To: <354080@nixpkgs.nixlore.dev>
References: <354080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354080#issuecomment-2468072859
X-GitHub-Login: clushie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixpkgs-unstable

`zed-editor` wouldn't start with `WAYLAND_DISPLAY` set. 

`nix-shell -p vulkan-tools --run vulkaninfo` segfaults

`WL_RENDERER=vulkan sway` results in a white screen.

Disabling `amdvlk` fixed all those issues for me on  `AMD Ryzen 7 7840U w/ Radeon  780M Graphics`

Thank you all for the pointer :).

From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: UpdateUI: skip show logodlmopen steamui.so failed: /lib32/libcairo.so.2: undefined symbol: pixman_image_set_dither
Date: Fri, 25 Oct 2024 16:28:14 +0000
Message-ID: <351023.c2438266843@nixpkgs.nixlore.dev>
In-Reply-To: <351023@nixpkgs.nixlore.dev>
References: <351023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351023#issuecomment-2438266843
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my configuration has the same issue, all I do is `programs.steam.enable = true`.

My nixpkgs input to my flake is `github:nixos/nixpkgs/cabaf14d3e69c9921d7acedf5d7d60bb2b90be02`(a commit on nixpkgs-unstable, which is the branch I follow)

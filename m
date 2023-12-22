From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] overskride: init at 0.5.6
Date: Fri, 22 Dec 2023 11:51:44 +0000
Message-ID: <269055.c1867596679@nixpkgs.nixlore.dev>
In-Reply-To: <269055@nixpkgs.nixlore.dev>
References: <269055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269055#issuecomment-1867596679
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds do you know if the cargo builder can build meson projects with a ninja backend?
I wasn't able to get it to work (the same for [tailor-gui](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/os-specific/linux/tailor-gui/default.nix#L50), which has a similar setup).

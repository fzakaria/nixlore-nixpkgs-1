From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magnetic-catppuccin-gtk: init at 0-unstable-2024-06-27
Date: Tue, 02 Jul 2024 16:10:59 +0000
Message-ID: <323898.rc1662810572@nixpkgs.nixlore.dev>
In-Reply-To: <323898.r2154288430@nixpkgs.nixlore.dev>
References: <323898@nixpkgs.nixlore.dev> <323898.r2154288430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323898#discussion_r1662810572
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-gtk-theme/package.nix b/pkgs/by-name/ca/catppuccin-gtk-theme/package.nix

We should probably use `--tweaks` it seems pretty important for installing the diffrent flavours and etc
https://github.com/Fausto-Korpsvart/Catppuccin-GTK-Theme/blob/0bd2869e7f0fdb36c720a4fb873d4fed361b0606/themes/install.sh#L68-73

From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootNanoPiR5S: init
Date: Thu, 09 Oct 2025 09:23:46 +0000
Message-ID: <371136.rc2416126744@nixpkgs.nixlore.dev>
In-Reply-To: <371136.patch.24f5f977bbdf@nixpkgs.nixlore.dev>
References: <371136@nixpkgs.nixlore.dev> <371136.patch.24f5f977bbdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371136#discussion_r2416126744
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix

Can you please move this down so the alphabetical order is correct? The order in `pkgs/top-level/all-packages.nix` looks correct.

Also please add spaces around the string in `["aarch64-linux"]`.

From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_scx: init at 6.10
Date: Tue, 30 Jul 2024 16:24:41 +0000
Message-ID: <331014.c2258740564@nixpkgs.nixlore.dev>
In-Reply-To: <331014@nixpkgs.nixlore.dev>
References: <331014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331014#issuecomment-2258740564
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My suggestion is: instead of adding this kernel to Nixpkgs' pkgs, add it to `https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/patches.nix`. Note that there is `extraConfig` field in the `{name, patch, extraConfig}`attribute sets to solidify the feature.

That'll also require maintenance (patch is rebased on every kernel release) and user inconvenience of rebuilding the kernel on every bump. And I am not sure if people would want to make this patch a default on NixOS.

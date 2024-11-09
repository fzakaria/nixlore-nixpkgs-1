From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] hexpatch: init at 1.9.3
Date: Sat, 09 Nov 2024 11:34:14 +0000
Message-ID: <346040.rc1835344485@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040#discussion_r1835344485
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexpatch/default.nix b/pkgs/tools/misc/hexpatch/default.nix

Could you move this package to `pkgs/by-name/he/hexpatch/package.nix`?

You just added this .nix file without referencing it in `pkgs/top-level/all-packages.nix`. New packages should go into `pkgs/by-name` where they will be picked up automatically.

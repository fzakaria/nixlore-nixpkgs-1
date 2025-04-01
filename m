From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove some unused patches files
Date: Tue, 01 Apr 2025 03:24:07 +0000
Message-ID: <394746.rc2022081049@nixpkgs.nixlore.dev>
In-Reply-To: <394746.patch.0489b3976a71@nixpkgs.nixlore.dev>
References: <394746@nixpkgs.nixlore.dev> <394746.patch.0489b3976a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394746#discussion_r2022081049
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/patches/image-nvim/magick.patch b/pkgs/applications/editors/vim/plugins/patches/image-nvim/magick.patch

This one is good to remove. That was migrated to be constructed in `luaPackages`

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/pkgs: remove `with lib;`, part 2
Date: Sat, 17 Aug 2024 13:21:31 +0000
Message-ID: <335232.rc1720776197@nixpkgs.nixlore.dev>
In-Reply-To: <335232.patch.549dbd2a6b1e@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev> <335232.patch.549dbd2a6b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232#discussion_r1720776197
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix

https://github.com/NixOS/nixpkgs/blob/6fe849b249486cb6da455ed5e0675b5e433efd08/pkgs/applications/editors/vim/plugins/updater.nix#L36

This change causes a rebuild because it pulls in everything in the directory.

I think for an updater script, that's fine, if bad manners.

From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use new cargo fetcher part 12
Date: Wed, 20 Nov 2024 15:42:47 +0000
Message-ID: <357296.rc1850557507@nixpkgs.nixlore.dev>
In-Reply-To: <357296.rc1850554537@nixpkgs.nixlore.dev>
References: <357296@nixpkgs.nixlore.dev> <357296.rc1850554537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357296#discussion_r1850557507
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chroot-realpath/package.nix b/pkgs/by-name/ch/chroot-realpath/package.nix

the source is in the tree anyway, there is no benefit switching the deps fetcher here

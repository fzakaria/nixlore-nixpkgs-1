From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Switch to fetching source git instead of source tarball
Date: Mon, 15 Apr 2024 08:42:24 +0000
Message-ID: <304116.c2056224564@nixpkgs.nixlore.dev>
In-Reply-To: <304116@nixpkgs.nixlore.dev>
References: <304116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304116#issuecomment-2056224564
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't use LFS, I could just add the respositories needed - looking at arch [pkgbuild](https://gitlab.archlinux.org/archlinux/packaging/packages/blender/-/blob/80254b9abc0123fa0664ebe7c0da9716fc375627/PKGBUILD), there's three additional repos to include.

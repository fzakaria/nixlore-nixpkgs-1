From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: clonezilla
Date: Fri, 20 Mar 2026 05:33:32 +0000
Message-ID: <339065.c4095721906@nixpkgs.nixlore.dev>
In-Reply-To: <339065@nixpkgs.nixlore.dev>
References: <339065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339065#issuecomment-4095721906
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried to make clonezilla package. It needs another package named drbl which also doesn't exist in nixpkgs. With Arch [package](https://gitlab.archlinux.org/archlinux/packaging/packages/drbl/-/blob/main/PKGBUILD?ref_type=heads) as reference. I found out that it needs `/etc/drbl/drbl.conf` so nixos module is required. Good luck for anyone who interested.

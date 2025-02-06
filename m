From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-kernel-2.3.0: not possible to build using kernel 6.13
Date: Thu, 06 Feb 2025 19:08:38 +0000
Message-ID: <378790.c2640762273@nixpkgs.nixlore.dev>
In-Reply-To: <378790@nixpkgs.nixlore.dev>
References: <378790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378790#issuecomment-2640762273
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a zfs_unstable in nixpkgs, if someone wants to test that out, they could bump it.

but anyways a (official) 2.3.0 will not be buildable by a kernel 6.13

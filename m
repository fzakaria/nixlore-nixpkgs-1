From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit_gnome: move to pkgs/by-name, use finalAttrs
Date: Mon, 27 May 2024 14:08:23 +0000
Message-ID: <315057.c2133562602@nixpkgs.nixlore.dev>
In-Reply-To: <315057@nixpkgs.nixlore.dev>
References: <315057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315057#issuecomment-2133562602
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with the first commit. The point of `libexec` is to _disallow_ exactly this.
https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch04s07.html

> `/usr/libexec` includes internal binaries that are not intended to be executed directly by users or shell scripts.

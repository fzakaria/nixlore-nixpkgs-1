From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamesdsp: build with qt6
Date: Sat, 27 Jul 2024 14:19:35 +0000
Message-ID: <330388.c2254162193@nixpkgs.nixlore.dev>
In-Reply-To: <330388@nixpkgs.nixlore.dev>
References: <330388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330388#issuecomment-2254162193
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We may want to make a `jamesdsp-qt5`? But I'm not sure what the upstream situation looks like. Otherwise LGTM
> 
> Result of `nixpkgs-review pr 330388` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 2 packages built:

They explicitly recommend using Qt6, and the official Flatpak uses Qt6 as well. I don't really see any reason for having a Qt5 variant.

From: "yash-garg" <yash-garg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: auto-update, fix the patches
Date: Mon, 08 Jul 2024 14:02:02 +0000
Message-ID: <325257.c2214164821@nixpkgs.nixlore.dev>
In-Reply-To: <325257@nixpkgs.nixlore.dev>
References: <325257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325257#issuecomment-2214164821
X-GitHub-Login: yash-garg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey, this is pretty cool, but the creator of the original Extension said [he'd prefer if we didn't package his Extension](https://github.com/domferr/tilingshell/issues/68#issuecomment-2212487614)
> 
> Btw: How did you manage to package it? I tried to understand how, but the readme.md isn't exactly a detailed how-to guide
> 
> How do I run buildGnomeExtension.nix and how do I "feed the correct arguments into it"?

@Neon-44 The data is being mapped from the `extensions.json` file below, it builds all the extensions provided a valid json accordingly.

https://github.com/NixOS/nixpkgs/blob/cfa2c8198e11a7d3a773a4863ae6fb8d8e8a2cd4/pkgs/desktops/gnome/extensions/default.nix#L6-L30

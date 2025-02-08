From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: init
Date: Sat, 08 Feb 2025 21:15:49 +0000
Message-ID: <380312.c2645944269@nixpkgs.nixlore.dev>
In-Reply-To: <380312@nixpkgs.nixlore.dev>
References: <380312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380312#issuecomment-2645944269
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tbh I don't really get the point of this setup hook because it is unclear what the relevant interface of a "libcosmic app" is. This just looks like a bunch of miscellaneous Cargo stuff that isn't really specific to libcosmic.

It mostly does some boilerplate required for every libcosmic application, that is mostly wrapping the binary to with dependencies:
https://github.com/NixOS/nixpkgs/blob/38fa1a528eee73108e8631ed2ed3743fe87870f3/pkgs/by-name/co/cosmic-ext-tweaks/package.nix#L63-L65

https://github.com/NixOS/nixpkgs/blob/38fa1a528eee73108e8631ed2ed3743fe87870f3/pkgs/by-name/co/cosmic-ext-tweaks/package.nix#L40-L47

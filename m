From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-staging: enable wayland driver build by default
Date: Sat, 20 Jan 2024 20:37:48 +0000
Message-ID: <282290.c1902259998@nixpkgs.nixlore.dev>
In-Reply-To: <282290@nixpkgs.nixlore.dev>
References: <282290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282290#issuecomment-1902259998
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/blob/0ca47b7e27f08b07ca5bdece3a8fe9a37a60644f/pkgs/applications/emulators/wine/base.nix#L49
> 
> Will add -wayland to pname for all packages with waylandSupport flag set, which shouldn't be the case for staging/unstable right?

I'm not sure. The code is very explicit at setting `pname` based on `waylandSupport` flag and not on wine source. I agree it would probably make more sense to name as `wine-wayland` only a fork. But the `pname` propagation is a bit convoluted.

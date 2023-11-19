From: "YanniPapandreou" <YanniPapandreou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python2.7-wheel
Date: Sun, 19 Nov 2023 11:51:14 +0000
Message-ID: <268297.c1817830896@nixpkgs.nixlore.dev>
In-Reply-To: <268297@nixpkgs.nixlore.dev>
References: <268297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268297#issuecomment-1817830896
X-GitHub-Login: YanniPapandreou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is closed but I still am running into this issue when running `nixos-rebuild`. I have even updated my nixos flake with `nix flake update` and am still getting this error. This is my nixpkgs input: `nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable"`. Should I be using a different one to get this fix?

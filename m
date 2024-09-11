From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: bump required Bash version from 4 to 5
Date: Wed, 11 Sep 2024 14:00:46 +0000
Message-ID: <340765.c2343763659@nixpkgs.nixlore.dev>
In-Reply-To: <340765@nixpkgs.nixlore.dev>
References: <340765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340765#issuecomment-2343763659
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @roberth in case you know of some other cases on the Nix side that this change may affect.

I expect no issues despite Nix's bad coupling with stdenv, which it shouldn't have.
Which reminds me to subtly announce:

In Nixpkgs we now have [`pkgs.devShellTools`](https://nixos.org/manual/nixpkgs/unstable/index.html#chap-devShellTools) which can generate a shell runner that is more contribution friendly because it does not come with the interface stability expectations that code built into Nix has. It already works quite well for non-structuredAttrs derivations.

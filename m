From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: corretto19 has wrong `meta.position` (maybe related to usage of `overrideAttrs`?)
Date: Mon, 04 Dec 2023 22:25:39 +0000
Message-ID: <272142.c1839598357@nixpkgs.nixlore.dev>
In-Reply-To: <272142@nixpkgs.nixlore.dev>
References: <272142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272142#issuecomment-1839598357
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Transferred to nixpkgs as nixos-search just uses `meta.position`, which is determined by `mkDerivation` in `pkgs/stdenv/generic/make-derivation.nix`. I am not sure what is going on here exactly, but note that `corretto11` does seem to have the correct position.

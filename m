From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Kanboard
Date: Tue, 02 Apr 2024 14:54:09 +0000
Message-ID: <288788.c2032272258@nixpkgs.nixlore.dev>
In-Reply-To: <288788@nixpkgs.nixlore.dev>
References: <288788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288788#issuecomment-2032272258
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a little sidenote (which I just noticed):
The Kanboard package was [removed last year due to its lack of utility](https://github.com/NixOS/nixpkgs/pull/214791)

For those interested in downloading the packages, akin to the now-removed package, the following suffices:
```
pkgs.fetchFromGitHub {
  owner = "kanboard";
  repo = "kanboard";
  rev = "v1.2.35";
  hash = "sha256-pWtI2Uuf/KbNNFP2To3HuGyGMe/4DERXmnnYuTFfVCY=";
};
```

As far as I can tell, for practical applications, a NixOS options similar to that for WordPress [^1] are necessary.

[^1]: https://github.com/NixOS/nixpkgs/blob/5350f74b81e49a9b0ac379db16a13de48a3da425/nixos/modules/services/web-apps/wordpress.nix

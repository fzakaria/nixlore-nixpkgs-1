From: "liam-murphy14" <liam-murphy14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add python undetected chromedriver
Date: Sun, 21 Jul 2024 17:28:59 +0000
Message-ID: <316536.c2241720342@nixpkgs.nixlore.dev>
In-Reply-To: <316536@nixpkgs.nixlore.dev>
References: <316536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316536#issuecomment-2241720342
X-GitHub-Login: liam-murphy14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ToasterUwU, @Titaniumtown, I am closing this PR. It looks like somebody recently merged a PR for undetected-chromedriver, see [this derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/un/undetected-chromedriver/package.nix), and the corresponding [nix python module](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/undetected-chromedriver/default.nix). Thanks for the support on this. I have not gotten a chance to test the derivation, but I am hopeful that it will work ! I will keep [my PR for nodriver](https://github.com/NixOS/nixpkgs/pull/326242) open as well, so hopefully that will get merged. Thanks again !

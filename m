From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 11:12:42 +0000
Message-ID: <373563.rc1914645018@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1914615202@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1914615202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914645018
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

Also, my interest has been to maintain [slither-analyzer](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=slither)  [echidna](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=echidna), which transitively dependon on `web3.py`.

if that's what you meant by "deep packages".

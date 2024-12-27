From: "seriousben" <seriousben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Fri, 27 Dec 2024 15:48:12 +0000
Message-ID: <356803.c2563819272@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2563819272
X-GitHub-Login: seriousben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing the following offline worked for me. I struggled a little bit figuring out how/where to run `nix-build -A python311Packages.dns`.
```
git clone https://github.com/NixOS/nixpkgs.git
git switch nixos-24.05
nix-build -A python311Packages.dns
```

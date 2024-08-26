From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: fix script shebang to use python-env
Date: Mon, 26 Aug 2024 10:03:47 +0000
Message-ID: <337285.c2309834582@nixpkgs.nixlore.dev>
In-Reply-To: <337285@nixpkgs.nixlore.dev>
References: <337285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337285#issuecomment-2309834582
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to build it and run it on my system and it seems to produce the old shebang. Maybe I am doing something wrong (this is my first time doing something like this)?

This is what I did:

```sh
git clone --depth 10 github.com:aos/nixpkgs aos-nixpkgs --single-branch --branch=rns-python-wrap 
cd aos-nixpkgs
nix-build -A python3Packages.rns  
 ./result/bin/rnodeconf --autoinstall
```

From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.guix does not exist
Date: Wed, 01 May 2024 20:15:07 +0000
Message-ID: <308327.c2089064670@nixpkgs.nixlore.dev>
In-Reply-To: <308327@nixpkgs.nixlore.dev>
References: <308327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308327#issuecomment-2089064670
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woops my bad its been a while since I wrote a module...

Regardless, I realized that `services/misc/guix` did not exist in my nixpkgs outPath. I did some digging on the github and "solved" this issue by setting my system flake as follows:
```
    nixpkgs.url = "github:nixos/nixpkgs/nixos-23.11";
```
instead of `github:nixos/nixpkgs/23.11` (ie the 23.11 tag). Don't know if this is user error on my part or something bigger. 

Marking as closed.

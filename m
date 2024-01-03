From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.1.1 -> 2.1.2
Date: Wed, 03 Jan 2024 09:24:57 +0000
Message-ID: <274395.c1875064266@nixpkgs.nixlore.dev>
In-Reply-To: <274395@nixpkgs.nixlore.dev>
References: <274395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274395#issuecomment-1875064266
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada H'm, I just tried this and got the substitutes from cachix:
```
❯ nix build -I nixpkgs=flake:github:NixOS/nixpkgs/master -f '<nixpkgs>' --arg config '{ cudaSupport = true; allowUnfree = true; }' -L python3Packages.torch --print-out-paths 
/nix/store/d7yql986amkzw0s27fggxnm844cjsvba-python3.11-torch-2.1.2
```

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: Add mainProgram
Date: Sun, 01 Sep 2024 00:40:02 +0000
Message-ID: <338694.c2323091020@nixpkgs.nixlore.dev>
In-Reply-To: <338694@nixpkgs.nixlore.dev>
References: <338694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338694#issuecomment-2323091020
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought that was a separate package.

```
$ ls $(nix build nixpkgs#nix-index --print-out-paths --no-link)/bin
nix-channel-index  nix-index  nix-locate
```

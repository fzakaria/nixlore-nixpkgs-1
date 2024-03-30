From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sportstracker: init at 8.0.1
Date: Sat, 30 Mar 2024 10:12:37 +0000
Message-ID: <300075.c2028001967@nixpkgs.nixlore.dev>
In-Reply-To: <300075@nixpkgs.nixlore.dev>
References: <300075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300075#issuecomment-2028001967
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I test? It doesn't appear on search.nixos.org ?

It won't appear there unless this PR gets merged.

Until then you can either clone the repository and git checkout to my PR branch and run
```sh
nix-shell -I nixpkgs=. -p sportstracker
```
or
if you don't want to clone manually you can just run
```sh
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/68e5e1732a328c9878a02cdece0a2b3403bfbec8.tar.gz -p sportstracker
```

Running this/these will temporarily make `SportsTracker` availiable as an executable in your current shell session.

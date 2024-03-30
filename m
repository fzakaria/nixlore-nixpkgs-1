From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sportstracker: init at 8.0.1
Date: Sat, 30 Mar 2024 12:44:19 +0000
Message-ID: <300075.c2028042702@nixpkgs.nixlore.dev>
In-Reply-To: <300075@nixpkgs.nixlore.dev>
References: <300075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300075#issuecomment-2028042702
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I pushed a patch which causes it to not crash when opening the graph view. Not sure if it solves your crash as well.

New command to run:
```sh
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/6353e8b2c7a5c820b262955ced2cb653b5e173ce.tar.gz -p sportstracker
```

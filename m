From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: netexec
Date: Wed, 19 Feb 2025 23:32:22 +0000
Message-ID: <383232.c2670011297@nixpkgs.nixlore.dev>
In-Reply-To: <383232@nixpkgs.nixlore.dev>
References: <383232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383232#issuecomment-2670011297
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how can i force my hm to use the fixed revision

Since you're using flakes you may update your locked version of nixpkgs.

If you only want to update the nixpkgs input, the command is:
```
nix flake lock --update-input nixpkgs
```
if you want to update all your flake inputs you can just do:
```
nix flake update
```

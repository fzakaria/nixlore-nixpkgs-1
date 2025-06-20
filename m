From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.14.1 -> 2.15.0
Date: Fri, 20 Jun 2025 22:02:35 +0000
Message-ID: <418322.c2993018818@nixpkgs.nixlore.dev>
In-Reply-To: <418322@nixpkgs.nixlore.dev>
References: <418322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418322#issuecomment-2993018818
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unsuccessful in reproducing the reported build failures against either of these outputs: 

```
$ nix build github:r-ryantm/nixpkgs/efbf1580dc2ce6dffe7f852bfeabf3dfe31fe9e5#linuxPackages_latest-libre.ena
$ nix build github:r-ryantm/nixpkgs/efbf1580dc2ce6dffe7f852bfeabf3dfe31fe9e5#linuxPackages_5_15.ena
```

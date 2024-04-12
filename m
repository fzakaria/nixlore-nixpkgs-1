From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.dkjson: 2.6-1 -> 2.7-1
Date: Fri, 12 Apr 2024 14:09:56 +0000
Message-ID: <303608.c2051837483@nixpkgs.nixlore.dev>
In-Reply-To: <303608@nixpkgs.nixlore.dev>
References: <303608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303608#issuecomment-2051837483
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the hashes and now everything seems to work fine, even on different systems:
```
nix build github:GaetanLepage/nixpkgs/dkjson#luaPackages.dkjson --refresh -L
```

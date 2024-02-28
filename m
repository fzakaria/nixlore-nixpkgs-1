From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `lib`: Remove unneeded polyfills
Date: Wed, 28 Feb 2024 21:55:29 +0000
Message-ID: <287369.c1969985893@nixpkgs.nixlore.dev>
In-Reply-To: <287369@nixpkgs.nixlore.dev>
References: <287369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287369#issuecomment-1969985893
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to confirm that the first 2.3 in Nixpkgs also supported all these builtins.

Was easy to find a pre-built version with [this page](https://lazamar.co.uk/nix-versions/?package=nix&version=2.3&fullName=nix-2.3&keyName=nixStable&revision=d93fb7b27207ae63a2e5c5b878f249a5a9fd9dd6&channel=nixpkgs-unstable#instructions) :)

Specifically
```
$ nix-build https://github.com/NixOS/nixpkgs/archive/d93fb7b27207ae63a2e5c5b878f249a5a9fd9dd6.tar.gz -A nixStable
/nix/store/igc3zwndrl6aa60y2rfbx1f98d7wrqnv-nix-2.3
```

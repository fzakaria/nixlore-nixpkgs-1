From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prl-tools: init Rosetta support
Date: Thu, 05 Sep 2024 00:39:16 +0000
Message-ID: <334661.c2330381168@nixpkgs.nixlore.dev>
In-Reply-To: <334661@nixpkgs.nixlore.dev>
References: <334661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334661#issuecomment-2330381168
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's dog slow but I was actually able to run
```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs#legacyPackages.x86_64-linux.slack
```
and get to the login screen.

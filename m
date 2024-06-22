From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blightmud: support aarch64-darwin
Date: Sat, 22 Jun 2024 10:13:50 +0000
Message-ID: <321605.c2183969843@nixpkgs.nixlore.dev>
In-Reply-To: <321605@nixpkgs.nixlore.dev>
References: <321605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321605#issuecomment-2183969843
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erratic-pattern Should be working now, could you please test it?

```
nix run 'nixpkgs#nixpkgs-review' -- pr --print-result 321727
blightmud
```

or if you don't have `nixpkgs` checked out:

```
nix run "github:matteo-pacini/nixpkgs?ref=blightmud-fix#blightmud"
```

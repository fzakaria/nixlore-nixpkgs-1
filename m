From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinyfugue: support aarch64-darwin
Date: Sat, 22 Jun 2024 09:55:56 +0000
Message-ID: <321611.c2183964993@nixpkgs.nixlore.dev>
In-Reply-To: <321611@nixpkgs.nixlore.dev>
References: <321611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321611#issuecomment-2183964993
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erratic-pattern I think it's fixed, works on my `aarch64-darwin`, if you could have a look it would be great:

```
nix run 'nixpkgs#nixpkgs-review' -- pr --print-result 321724
tf
```

or if you don't have `nixpkgs` checked out:

```
nix run "github:matteo-pacini/nixpkgs?ref=tinyfugue-fix#tinyfugue"
```

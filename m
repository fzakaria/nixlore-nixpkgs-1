From: "gerardbosch" <gerardbosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian requires Electron 25 now EOL
Date: Sat, 16 Dec 2023 10:48:46 +0000
Message-ID: <273611.c1858787741@nixpkgs.nixlore.dev>
In-Reply-To: <273611@nixpkgs.nixlore.dev>
References: <273611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273611#issuecomment-1858787741
X-GitHub-Login: gerardbosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, may I ask a little offtopic? I'm facing this issue too, but it took me some time to figure out that was Obsidian the package causing this error. That's because I upgrade all my packages with:

```
NIXPKGS_ALLOW_UNFREE=1 nix profile upgrade --impure '.*'
```

But when I do this, there's no clue (no log) about which is the package causing the error.
So, is there any way to get a little more detailed output or log? Thanks!

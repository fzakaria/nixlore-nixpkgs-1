From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_23 is not exported for non-Darwin systems
Date: Mon, 23 Sep 2024 09:25:45 +0000
Message-ID: <343923.c2367667616@nixpkgs.nixlore.dev>
In-Reply-To: <343923@nixpkgs.nixlore.dev>
References: <343923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343923#issuecomment-2367667616
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean by "not exported"? If I do 

```
nix build .#go_1_23
```

on a recent nixpkgs master commit I can build the package on x86_64-linux.

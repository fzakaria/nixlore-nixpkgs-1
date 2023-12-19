From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: k9s 0.29.1 on aarch64-darwin
Date: Tue, 19 Dec 2023 07:21:34 +0000
Message-ID: <275336.c1862244462@nixpkgs.nixlore.dev>
In-Reply-To: <275336@nixpkgs.nixlore.dev>
References: <275336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275336#issuecomment-1862244462
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shirok1 the override doesn't seem to be applied, it would change the `vendorHash`. Might be easiest to checkout nixpkgs, apply the change and run 
```
nix build .#k9s
```

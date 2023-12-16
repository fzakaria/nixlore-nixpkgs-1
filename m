From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.pytensor
Date: Sat, 16 Dec 2023 20:11:01 +0000
Message-ID: <274566.c1858921096@nixpkgs.nixlore.dev>
In-Reply-To: <274566@nixpkgs.nixlore.dev>
References: <274566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274566#issuecomment-1858921096
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on lastest master 3b5083b83662210ef84325b879f5ec9189933822

```
nix-build -A python311Packages.jaxlib
/nix/store/nyrkwc6fvb5k9dx00d78qj0ihp8cc1kf-python3.11-jaxlib-0.4.23

nix-build -A python311Packages.pytensor
/nix/store/3c322953lmldvc7kcdcqi93c6plqw0q2-python3.11-pytensor-2.18.4

```

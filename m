From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p is broken when using nixpkgs.lib.nixosSystem
Date: Tue, 04 Nov 2025 12:20:15 +0000
Message-ID: <318300.c3485704251@nixpkgs.nixlore.dev>
In-Reply-To: <318300@nixpkgs.nixlore.dev>
References: <318300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318300#issuecomment-3485704251
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can be turned off, it's not unconditional.

```
nixpkgs.flake.setFlakeRegistry = false;
nixpkgs.flake.setNixPath = false;
```

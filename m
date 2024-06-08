From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p is broken when using nixpkgs.lib.nixosSystem
Date: Sat, 08 Jun 2024 15:22:42 +0000
Message-ID: <318300.c2156074994@nixpkgs.nixlore.dev>
In-Reply-To: <318300@nixpkgs.nixlore.dev>
References: <318300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318300#issuecomment-2156074994
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debugging further. Somehow this slipped in:

```
$ echo $NIX_PATH
nixpkgs=flake:nixpkgs:/nix/var/nix/profiles/per-user/root/channels
```

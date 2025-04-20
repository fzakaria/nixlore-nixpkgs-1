From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exwm: add option to specify Emacs package
Date: Sun, 20 Apr 2025 22:24:43 +0000
Message-ID: <399840.c2817366741@nixpkgs.nixlore.dev>
In-Reply-To: <399840@nixpkgs.nixlore.dev>
References: <399840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399840#issuecomment-2817366741
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be useful for nix newcomers to use the Emacs they want (say `emacs-gtk`) for EXWM: even without this PR, you can use overlay to change the default Emacs like this

```nix
nixpkgs.overlays = [ (final: prev: { emacs = prev.emacs-gtk; }) ];
```

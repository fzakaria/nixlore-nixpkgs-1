From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-screenrec: 0.1.3 -> 0.1.4-unstable-2024-07-28
Date: Fri, 02 Aug 2024 17:21:05 +0000
Message-ID: <331628.c2265832126@nixpkgs.nixlore.dev>
In-Reply-To: <331628@nixpkgs.nixlore.dev>
References: <331628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331628#issuecomment-2265832126
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, when I applied this and tried to build:

```
╰🡒  nix build .#wl-screenrec
warning: Git tree '/home/cole/code/nixpkgs' is dirty
error: hash mismatch in fixed-output derivation '/nix/store/m27m32kwvdldbj7zb201wknz8r2kigj8-wl-screenrec-0.1.4-unstable-2024-07-28-vendor.tar.gz.drv':
         specified: sha256-dspknmYRb3BakKxGuJe05q1mSFRjTUfCXxSQJTDYtJQ=
            got:    sha256-AYirjrnk8SGTXk5IjzCep2AQJYPbgHAOOf47MUDYj4k=
error: 1 dependencies of derivation '/nix/store/4sg27hl2mb6j9p279wvd3s5d6g17hxnc-wl-screenrec-0.1.4-unstable-2024-07-28.drv' failed to build
```

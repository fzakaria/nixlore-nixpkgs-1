From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nchat:_3.67_=E2=86=92_5.2.11,_move_to_by-name,_?= =?utf-8?q?add_luftmensch-luftmensch_to_maintainers?=
Date: Wed, 02 Oct 2024 00:17:20 +0000
Message-ID: <345606.c2387304408@nixpkgs.nixlore.dev>
In-Reply-To: <345606@nixpkgs.nixlore.dev>
References: <345606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345606#issuecomment-2387304408
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work for me on darwin:
```sh
[nix-shell:~/.cache/nixpkgs-review/pr-345606]$ results/nchat/bin/nchat
Failed to load /nix/store/f80r6rnllkdkfrw9sar1vhr13ml5lv08-nchat-5.2.11/bin/..//nix/store/f80r6rnllkdkfrw9sar1vhr13ml5lv08-nchat-5.2.11/lib/libtgchat.dylib, skipping profile.
Protocol Telegram not supported
No profiles setup, exiting.
```

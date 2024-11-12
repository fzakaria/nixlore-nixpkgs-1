From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3altlayout: 0.3 -> 1.1.2
Date: Tue, 12 Nov 2024 22:25:57 +0000
Message-ID: <350970.c2471709203@nixpkgs.nixlore.dev>
In-Reply-To: <350970@nixpkgs.nixlore.dev>
References: <350970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350970#issuecomment-2471709203
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds now, but when I try to test it, I get:
```
[nix-shell:~/.cache/nixpkgs-review/pr-350970-5]$ ./results/i3altlayout-x86_64-linux/bin/i3altlayout
Traceback (most recent call last):
  File "/nix/store/990dnw9l9qp8jzjf3lv5cfifr2zbbnkq-i3altlayout-1.1.2/bin/.i3altlayout-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
TypeError: main() missing 2 required positional arguments: 'spath' and 'ppath'
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 350970`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- i3altlayout
- i3altlayout.dist

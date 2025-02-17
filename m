From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.19.2 -> 4.22.2
Date: Mon, 17 Feb 2025 20:47:12 +0000
Message-ID: <382863.r2621924320@nixpkgs.nixlore.dev>
In-Reply-To: <382863@nixpkgs.nixlore.dev>
References: <382863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382863#pullrequestreview-2621924320
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Major changelogs included in this bump:

https://github.com/go-acme/lego/releases/tag/v4.20.2
https://github.com/go-acme/lego/releases/tag/v4.21.0
https://github.com/go-acme/lego/releases/tag/v4.22.0
```console
$ nix build -f nixpkgs/ lego.passthru.tests --print-out-paths
/nix/store/cqfq0pxgbda8xpkhjdnrknmk69jm053p-vm-test-run-acme
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382863`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lego

Reviewed-by: getchoo <getchoo@users.noreply.github.com>

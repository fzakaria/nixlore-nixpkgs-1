From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcad: 3.30.1.3 -> 3.31.1.2
Date: Tue, 15 Oct 2024 18:49:00 +0000
Message-ID: <348782.c2414767810@nixpkgs.nixlore.dev>
In-Reply-To: <348782@nixpkgs.nixlore.dev>
References: <348782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348782#issuecomment-2414767810
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348782`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- qcad
```sh
$ results/qcad-x86_64-darwin/bin/qcad
QCAD version  3.31.1.2
22:51:40: Debug:    loading plugins...
22:51:40: Debug:    loading static plugins...
Segmentation fault: 11
```
Not a regression, the same issue on master.

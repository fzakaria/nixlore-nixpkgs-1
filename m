From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Wed, 25 Dec 2024 19:50:12 +0000
Message-ID: <368138.c2561986672@nixpkgs.nixlore.dev>
In-Reply-To: <368138@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#issuecomment-2561986672
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368138`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rquickshare
- rquickshare-legacy

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- rquickshare
- rquickshare-legacy

EDIT: Looks like virtualization problem, can someone with actual aarch hardware confirm these build failures?
```
    Error failed to build app:
    - Target aarch64-unknown-linux-gnu does not exist. Please run `rustup target list` to see the available targets.
```
```sh
$ rustup target list | rg aarch64-unknown-linux-gnu
aarch64-unknown-linux-gnu
```
EDIT2: ofborg builds this successfully

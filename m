From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: use makeBinaryWrapper to wrap kitty executable
Date: Mon, 04 Nov 2024 00:29:46 +0000
Message-ID: <352795.c2453647041@nixpkgs.nixlore.dev>
In-Reply-To: <352795@nixpkgs.nixlore.dev>
References: <352795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352795#issuecomment-2453647041
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4 packages built:
kitty kitty.kitten kitty.shell_integration kitty.terminfo

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352795`

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

## Results

Before:
```
› open ~/Applications/Home\ Manager\ Apps/kitty.app
_LSOpenURLsWithCompletionHandler() failed with error -54.
```
Now (This PR):

https://github.com/user-attachments/assets/7b19b885-239a-4f0e-b474-3470cc18573c

---

BTW, @liaowang11 could you change the title to `kitty: xxx` to comply with the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)?

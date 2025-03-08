From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pglive: init at 0.8.2
Date: Sat, 08 Mar 2025 05:56:22 +0000
Message-ID: <383022.c2708050278@nixpkgs.nixlore.dev>
In-Reply-To: <383022@nixpkgs.nixlore.dev>
References: <383022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383022#issuecomment-2708050278
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383022`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.pglive
- python312Packages.pglive.dist
- python313Packages.pglive
- python313Packages.pglive.dist
```
error: builder for '/nix/store/cfx0wqlmqja308rd67xbkbi32fiv015f-source.drv' failed with exit code 1;
       last 23 log lines:
       >
       > trying https://github.com/domarm-comat/pglive/archive/refs/tags/v0.8.2.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
```
tag got removed ?

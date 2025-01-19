From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Sun, 19 Jan 2025 15:15:36 +0000
Message-ID: <369259.c2600903589@nixpkgs.nixlore.dev>
In-Reply-To: <369259@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#issuecomment-2600903589
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369259`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- umu-launcher
- umu-launcher-unwrapped

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- umu-launcher
- umu-launcher-unwrapped

---

EDIT: pretty sure the failures are an issue on my end...

I ran:
```
nix run nixpkgs#nixpkgs-review -- pr 369259 --systems all --post-result --num-parallel-evals 4
```
And the error was:
```
error: a 'aarch64-linux' with features {} is required to build '/nix/store/3didswiigrjrvwg23ccr1fzlx7nxn414-fhsenv-ensure-gsettings-schemas-directory.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

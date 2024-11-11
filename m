From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.datalad: disable failing test
Date: Mon, 11 Nov 2024 15:22:55 +0000
Message-ID: <355222.c2468431693@nixpkgs.nixlore.dev>
In-Reply-To: <355222@nixpkgs.nixlore.dev>
References: <355222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355222#issuecomment-2468431693
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`heudiconv` fails to build because of `bids_validator`, see #353943
```
┃ │        ┌─ ⚠ python3.12-bids-validator-1.14.7.post0 failed with exit code 1 after ⏱ 7s in pythonRuntimeDepsCheckHook
┃ │     ┌─ ⏸ python3.12-pybids-0.17.2
┃ │  ┌─ ⏸ python3.12-nipype-1.8.6
┃ ├─ ⏸ python3.12-heudiconv-1.2.0
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python311Packages.heudiconv
- python311Packages.heudiconv.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist

  :white_check_mark: 12 packages built:

- datalad (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- datalad-gooey.dist (python312Packages.datalad-gooey.dist)
- datalad.dist (python312Packages.datalad.dist)
- python311Packages.datalad
- python311Packages.datalad-gooey
- python311Packages.datalad-gooey.dist
- python311Packages.datalad-next
- python311Packages.datalad-next.dist
- python311Packages.datalad.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist

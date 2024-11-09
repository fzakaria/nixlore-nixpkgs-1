From: "jorikvanveen" <jorikvanveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Sat, 09 Nov 2024 12:53:10 +0000
Message-ID: <353386.c2466204608@nixpkgs.nixlore.dev>
In-Reply-To: <353386@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#issuecomment-2466204608
X-GitHub-Login: jorikvanveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353386`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- isponsorblocktv
- isponsorblocktv.dist

  :white_check_mark: 59 packages built:

- browsr
- browsr.dist
- frogmouth
- frogmouth.dist
- harlequin
- harlequin.dist
- memray
- memray.dist
- oterm
- oterm.dist
- posting
- posting.dist
- python311Packages.manifestoo
- python311Packages.manifestoo.dist
- python311Packages.pytest-textual-snapshot
- python311Packages.pytest-textual-snapshot.dist
- python311Packages.textual
- python311Packages.textual-dev
- python311Packages.textual-dev.dist
- python311Packages.textual-fastdatatable
- python311Packages.textual-fastdatatable.dist
- python311Packages.textual-slider
- python311Packages.textual-slider.dist
- python311Packages.textual-textarea
- python311Packages.textual-textarea.dist
- python311Packages.textual-universal-directorytree
- python311Packages.textual-universal-directorytree.dist
- python311Packages.textual.dist
- python312Packages.manifestoo
- python312Packages.manifestoo.dist
- python312Packages.pytest-textual-snapshot
- python312Packages.pytest-textual-snapshot.dist
- python312Packages.textual
- python312Packages.textual-autocomplete
- python312Packages.textual-autocomplete.dist
- python312Packages.textual-dev
- python312Packages.textual-dev.dist
- python312Packages.textual-fastdatatable
- python312Packages.textual-fastdatatable.dist
- python312Packages.textual-slider
- python312Packages.textual-slider.dist
- python312Packages.textual-textarea
- python312Packages.textual-textarea.dist
- python312Packages.textual-universal-directorytree
- python312Packages.textual-universal-directorytree.dist
- python312Packages.textual.dist
- rich-cli
- rich-cli.dist
- smassh
- smassh.dist
- streamcontroller
- tftui
- tftui.dist
- toolong
- toolong.dist
- upiano
- upiano.dist
- wsrepl
- wsrepl.dist

 -----

 Sponsor block fails with this error, seems unrelated to these changes though.
 ```
> Checking runtime dependencies for isponsorblocktv-2.2.1-py3-none-any.whl
>   - rich==13.7.1 not satisfied by version 13.8.1
```

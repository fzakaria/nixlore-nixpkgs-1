From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: 0.33.4 -> 0.33.5
Date: Thu, 12 Dec 2024 13:01:44 +0000
Message-ID: <364217.c2538846232@nixpkgs.nixlore.dev>
In-Reply-To: <364217@nixpkgs.nixlore.dev>
References: <364217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364217#issuecomment-2538846232
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 364217`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python311Packages.heudiconv
- python311Packages.heudiconv.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist

  :white_check_mark: 21 packages built:

- bup
- datalad (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- datalad-gooey.dist (python312Packages.datalad-gooey.dist)
- datalad.dist (python312Packages.datalad.dist)
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- git-annex-metadata-gui.dist
- git-annex.doc (haskellPackages.git-annex.doc)
- python311Packages.datalad
- python311Packages.datalad-gooey
- python311Packages.datalad-gooey.dist
- python311Packages.datalad-next
- python311Packages.datalad-next.dist
- python311Packages.datalad.dist
- python311Packages.git-annex-adapter
- python311Packages.git-annex-adapter.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.git-annex-adapter
- python312Packages.git-annex-adapter.dist

(`heudiconv` is broken in master)

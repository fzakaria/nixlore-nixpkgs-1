From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bup: 0.33.3 -> 0.33.4
Date: Mon, 26 Aug 2024 10:12:12 +0000
Message-ID: <337403.c2309851091@nixpkgs.nixlore.dev>
In-Reply-To: <337403@nixpkgs.nixlore.dev>
References: <337403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337403#issuecomment-2309851091
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 337403` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- git-annex-metadata-gui
- git-annex-metadata-gui.dist
- python311Packages.git-annex-adapter
- python311Packages.git-annex-adapter.dist
- python312Packages.git-annex-adapter
- python312Packages.git-annex-adapter.dist

  19 packages built:

- bup
- datalad (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- datalad-gooey.dist (python312Packages.datalad-gooey.dist)
- datalad.dist (python312Packages.datalad.dist)
- git-annex (haskellPackages.git-annex)
- git-annex.doc (haskellPackages.git-annex.doc)
- python311Packages.datalad
- python311Packages.datalad-gooey
- python311Packages.datalad-gooey.dist
- python311Packages.datalad-next
- python311Packages.datalad-next.dist
- python311Packages.datalad.dist
- python311Packages.heudiconv
- python311Packages.heudiconv.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist

The failures seem unrelated.
EDIT: Some tests looks flaky: I've rerun and they now build.

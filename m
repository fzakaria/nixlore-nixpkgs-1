From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.system-fileio: disable test suite on darwin
Date: Wed, 14 May 2025 19:14:14 +0000
Message-ID: <407043.c2881286911@nixpkgs.nixlore.dev>
In-Reply-To: <407043@nixpkgs.nixlore.dev>
References: <407043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407043#issuecomment-2881286911
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407043`

---
### `x86_64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- haskellPackages.fluffy
- haskellPackages.fluffy.data
- haskellPackages.fluffy.doc
- haskellPackages.fs-sim
- haskellPackages.fs-sim.doc
- haskellPackages.quickcheck-state-machine

  :x: 15 packages failed to build:

- datalad (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- datalad-gooey.dist (python312Packages.datalad-gooey.dist)
- datalad.dist (python312Packages.datalad.dist)
- haskellPackages.sydtest-yesod
- haskellPackages.sydtest-yesod.doc
- haskellPackages.yesod-session-persist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-gooey.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.datalad.dist

  :white_check_mark: 83 packages built:

- git-annex (haskellPackages.git-annex)
- git-annex.doc (haskellPackages.git-annex.doc)
- haskellPackages.blacktip
- haskellPackages.blacktip.doc
- haskellPackages.classy-prelude-yesod
- haskellPackages.classy-prelude-yesod.doc
- haskellPackages.headroom
- haskellPackages.headroom.doc
- haskellPackages.hledger-web
- haskellPackages.hledger-web.doc
- haskellPackages.hnix-store-db
- haskellPackages.hnix-store-db.doc
- haskellPackages.hspec-yesod
- haskellPackages.hspec-yesod.doc
- haskellPackages.mega-sdist
- haskellPackages.mega-sdist.doc
- haskellPackages.mergeless-persistent
- haskellPackages.mergeless-persistent.doc
- haskellPackages.pantry
- haskellPackages.persistent-pagination
- haskellPackages.persistent-pagination.doc
- haskellPackages.persistent-qq
- haskellPackages.persistent-qq.doc
- haskellPackages.persistent-sqlite
- haskellPackages.persistent-sqlite.doc
- haskellPackages.serial-test-generators
- haskellPackages.serial-test-generators.doc
- haskellPackages.sizes
- haskellPackages.sizes.doc
- haskellPackages.stack
- haskellPackages.stack.doc
- haskellPackages.sydtest-persistent-sqlite
- haskellPackages.sydtest-persistent-sqlite.doc
- haskellPackages.system-fileio
- haskellPackages.system-fileio.doc
- haskellPackages.yesod
- haskellPackages.yesod-auth
- haskellPackages.yesod-auth-basic
- haskellPackages.yesod-auth-basic.doc
- haskellPackages.yesod-auth-hashdb
- haskellPackages.yesod-auth-hashdb.doc
- haskellPackages.yesod-auth-oauth
- haskellPackages.yesod-auth-oauth.doc
- haskellPackages.yesod-auth-oauth2
- haskellPackages.yesod-auth-oauth2.doc
- haskellPackages.yesod-auth.doc
- haskellPackages.yesod-csp
- haskellPackages.yesod-csp.doc
- haskellPackages.yesod-form
- haskellPackages.yesod-form-bootstrap4
- haskellPackages.yesod-form-bootstrap4.doc
- haskellPackages.yesod-form-bulma
- haskellPackages.yesod-form-bulma.doc
- haskellPackages.yesod-form-multi
- haskellPackages.yesod-form-multi.doc
- haskellPackages.yesod-form.doc
- haskellPackages.yesod-markdown
- haskellPackages.yesod-markdown.doc
- haskellPackages.yesod-media-simple
- haskellPackages.yesod-media-simple.doc
- haskellPackages.yesod-page-cursor
- haskellPackages.yesod-page-cursor.doc
- haskellPackages.yesod-paginator
- haskellPackages.yesod-paginator.doc
- haskellPackages.yesod-persistent
- haskellPackages.yesod-persistent.doc
- haskellPackages.yesod-recaptcha2
- haskellPackages.yesod-recaptcha2.doc
- haskellPackages.yesod-routes-flow
- haskellPackages.yesod-routes-flow.doc
- haskellPackages.yesod-static
- haskellPackages.yesod-static.doc
- haskellPackages.yesod-tableview
- haskellPackages.yesod-tableview.doc
- haskellPackages.yesod-test
- haskellPackages.yesod-test.doc
- haskellPackages.yesod.doc
- hledger-web
- python312Packages.git-annex-adapter
- python312Packages.git-annex-adapter.dist
- python313Packages.git-annex-adapter
- python313Packages.git-annex-adapter.dist
- stack

---
### `aarch64-darwin`

  :x: 17 packages failed to build:

- datalad (python312Packages.datalad)
- datalad-gooey (python312Packages.datalad-gooey)
- datalad-gooey.dist (python312Packages.datalad-gooey.dist)
- datalad.dist (python312Packages.datalad.dist)
- haskellPackages.persistent-pagination
- haskellPackages.persistent-pagination.doc
- haskellPackages.sydtest-yesod
- haskellPackages.sydtest-yesod.doc
- haskellPackages.yesod-session-persist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-gooey.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist
- python313Packages.datalad.dist

  :white_check_mark: 83 packages built:

- git-annex (haskellPackages.git-annex)
- git-annex.doc (haskellPackages.git-annex.doc)
- haskellPackages.blacktip
- haskellPackages.blacktip.doc
- haskellPackages.classy-prelude-yesod
- haskellPackages.classy-prelude-yesod.doc
- haskellPackages.fluffy
- haskellPackages.fluffy.data
- haskellPackages.fluffy.doc
- haskellPackages.fs-sim
- haskellPackages.fs-sim.doc
- haskellPackages.headroom
- haskellPackages.headroom.doc
- hledger-web (haskellPackages.hledger-web)
- hledger-web.doc (haskellPackages.hledger-web.doc)
- haskellPackages.hnix-store-db
- haskellPackages.hnix-store-db.doc
- haskellPackages.hspec-yesod
- haskellPackages.hspec-yesod.doc
- haskellPackages.mega-sdist
- haskellPackages.mega-sdist.doc
- haskellPackages.mergeless-persistent
- haskellPackages.mergeless-persistent.doc
- haskellPackages.pantry
- haskellPackages.persistent-qq
- haskellPackages.persistent-qq.doc
- haskellPackages.persistent-sqlite
- haskellPackages.persistent-sqlite.doc
- haskellPackages.quickcheck-state-machine
- haskellPackages.serial-test-generators
- haskellPackages.serial-test-generators.doc
- haskellPackages.sizes
- haskellPackages.sizes.doc
- stack (haskellPackages.stack)
- stack.doc (haskellPackages.stack.doc)
- haskellPackages.sydtest-persistent-sqlite
- haskellPackages.sydtest-persistent-sqlite.doc
- haskellPackages.system-fileio
- haskellPackages.system-fileio.doc
- haskellPackages.yesod
- haskellPackages.yesod-auth
- haskellPackages.yesod-auth-basic
- haskellPackages.yesod-auth-basic.doc
- haskellPackages.yesod-auth-hashdb
- haskellPackages.yesod-auth-hashdb.doc
- haskellPackages.yesod-auth-oauth
- haskellPackages.yesod-auth-oauth.doc
- haskellPackages.yesod-auth-oauth2
- haskellPackages.yesod-auth-oauth2.doc
- haskellPackages.yesod-auth.doc
- haskellPackages.yesod-csp
- haskellPackages.yesod-csp.doc
- haskellPackages.yesod-form
- haskellPackages.yesod-form-bootstrap4
- haskellPackages.yesod-form-bootstrap4.doc
- haskellPackages.yesod-form-bulma
- haskellPackages.yesod-form-bulma.doc
- haskellPackages.yesod-form-multi
- haskellPackages.yesod-form-multi.doc
- haskellPackages.yesod-form.doc
- haskellPackages.yesod-markdown
- haskellPackages.yesod-markdown.doc
- haskellPackages.yesod-media-simple
- haskellPackages.yesod-media-simple.doc
- haskellPackages.yesod-page-cursor
- haskellPackages.yesod-page-cursor.doc
- haskellPackages.yesod-persistent
- haskellPackages.yesod-persistent.doc
- haskellPackages.yesod-recaptcha2
- haskellPackages.yesod-recaptcha2.doc
- haskellPackages.yesod-routes-flow
- haskellPackages.yesod-routes-flow.doc
- haskellPackages.yesod-static
- haskellPackages.yesod-static.doc
- haskellPackages.yesod-tableview
- haskellPackages.yesod-tableview.doc
- haskellPackages.yesod-test
- haskellPackages.yesod-test.doc
- haskellPackages.yesod.doc
- python312Packages.git-annex-adapter
- python312Packages.git-annex-adapter.dist
- python313Packages.git-annex-adapter
- python313Packages.git-annex-adapter.dist

---

Since all of those were broken before... that's more than OK :)

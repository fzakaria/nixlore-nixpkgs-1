From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.blosc2: torch is not used when testing wheels
Date: Tue, 18 Feb 2025 09:04:19 +0000
Message-ID: <382961.c2665003997@nixpkgs.nixlore.dev>
In-Reply-To: <382961@nixpkgs.nixlore.dev>
References: <382961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382961#issuecomment-2665003997
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382961`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.elegy
- python312Packages.elegy.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist

  :x: 2 packages failed to build:

- python312Packages.sfepy
- python312Packages.sfepy.dist

  :white_check_mark: 69 packages built:

- python312Packages.apptools
- python312Packages.apptools.dist
- python312Packages.blosc2
- python312Packages.blosc2.dist
- python312Packages.deepdish
- python312Packages.deepdish.dist
- python312Packages.envisage
- python312Packages.envisage.dist
- python312Packages.flammkuchen
- python312Packages.flammkuchen.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.mdtraj
- python312Packages.mdtraj.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pyseries
- python312Packages.pyseries.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.tables
- python312Packages.tables.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.elegy
- python312Packages.elegy.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist

  :x: 2 packages failed to build:

- python312Packages.sfepy
- python312Packages.sfepy.dist

  :white_check_mark: 64 packages built:

- python312Packages.apptools
- python312Packages.apptools.dist
- python312Packages.blosc2
- python312Packages.blosc2.dist
- python312Packages.deepdish
- python312Packages.deepdish.dist
- python312Packages.envisage
- python312Packages.envisage.dist
- python312Packages.flammkuchen
- python312Packages.flammkuchen.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.mdtraj
- python312Packages.mdtraj.dist
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pyseries
- python312Packages.pyseries.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.tables
- python312Packages.tables.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- tocpdf
- tocpdf.dist

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.mayavi
- python312Packages.mayavi.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist

  :x: 2 packages failed to build:

- python312Packages.sfepy
- python312Packages.sfepy.dist

  :white_check_mark: 63 packages built:

- python312Packages.apptools
- python312Packages.apptools.dist
- python312Packages.blosc2
- python312Packages.blosc2.dist
- python312Packages.deepdish
- python312Packages.deepdish.dist
- python312Packages.envisage
- python312Packages.envisage.dist
- python312Packages.flammkuchen
- python312Packages.flammkuchen.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.mdtraj
- python312Packages.mdtraj.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pyseries
- python312Packages.pyseries.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.tables
- python312Packages.tables.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---
### `aarch64-darwin`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.elegy
- python312Packages.elegy.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python313Packages.mayavi
- python313Packages.mayavi.dist

  :x: 2 packages failed to build:

- python312Packages.sfepy
- python312Packages.sfepy.dist

  :white_check_mark: 63 packages built:

- python312Packages.apptools
- python312Packages.apptools.dist
- python312Packages.blosc2
- python312Packages.blosc2.dist
- python312Packages.deepdish
- python312Packages.deepdish.dist
- python312Packages.envisage
- python312Packages.envisage.dist
- python312Packages.flammkuchen
- python312Packages.flammkuchen.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.mdtraj
- python312Packages.mdtraj.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pyseries
- python312Packages.pyseries.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.tables
- python312Packages.tables.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tocpdf
- tocpdf.dist
- unstructured-api

From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyyaml-env-tag: 0.1 -> 1.1
Date: Sat, 17 May 2025 21:09:17 +0000
Message-ID: <407711.c2888584830@nixpkgs.nixlore.dev>
In-Reply-To: <407711@nixpkgs.nixlore.dev>
References: <407711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407711#issuecomment-2888584830
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407711`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- cura
- netbox_4_1
- python313Packages.mkdocs-minify-plugin
- python313Packages.mkdocs-minify-plugin.dist

  :x: 90 packages failed to build:

- bambu-studio
- bambu-studio.debug
- cantor (libsForQt5.cantor, plasma5Packages.cantor)
- dartsim
- haskellPackages.srtree
- haskellPackages.srtree.doc
- hydrus
- hydrus.doc
- jasp-desktop
- labplot
- mike (python312Packages.mike)
- mike.dist (python312Packages.mike.dist)
- netbox (netbox_4_2)
- ntfy-sh
- openturns
- orca-slicer
- orca-slicer.debug
- prefect
- prefect.dist
- prusa-slicer
- prusa-slicer.debug
- python312Packages.dartsim
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python312Packages.netbox-attachments
- python312Packages.netbox-attachments.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-contract
- python312Packages.netbox-contract.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python312Packages.openturns
- python312Packages.pygmo
- python312Packages.pynest2d
- python312Packages.rpy2
- python312Packages.rpy2.dist
- python313Packages.banks
- python313Packages.banks.dist
- python313Packages.dartsim
- python313Packages.mike
- python313Packages.mike.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.openturns
- python313Packages.pygmo
- python313Packages.pynest2d
- python313Packages.rpy2
- python313Packages.rpy2.dist
- resorter
- sage
- sageWithDoc
- shogun
- shogun.dev
- shogun.doc
- stellarium
- super-slicer (super-slicer-latest)
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer.debug (super-slicer-latest.debug)

  :white_check_mark: 122 packages built:

- codechecker
- codechecker.dist
- copier
- copier.dist
- griffe (python312Packages.griffe)
- griffe.dist (python312Packages.griffe.dist)
- haskellPackages.hmatrix-nlopt
- haskellPackages.hmatrix-nlopt.doc
- haskellPackages.nlopt-haskell
- haskellPackages.nlopt-haskell.doc
- libnest2d
- mkdocs (python312Packages.mkdocs)
- mkdocs.dist (python312Packages.mkdocs.dist)
- nlopt
- nlopt.doc
- pagmo2
- python312Packages.banks
- python312Packages.banks.dist
- python312Packages.canals
- python312Packages.canals.dist
- python312Packages.mkdocs-autolinks-plugin
- python312Packages.mkdocs-autolinks-plugin.dist
- python312Packages.mkdocs-autorefs
- python312Packages.mkdocs-autorefs.dist
- python312Packages.mkdocs-awesome-nav
- python312Packages.mkdocs-awesome-nav.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python312Packages.mkdocs-drawio-file
- python312Packages.mkdocs-drawio-file.dist
- python312Packages.mkdocs-exclude
- python312Packages.mkdocs-exclude.dist
- python312Packages.mkdocs-git-authors-plugin
- python312Packages.mkdocs-git-authors-plugin.dist
- python312Packages.mkdocs-git-committers-plugin-2
- python312Packages.mkdocs-git-committers-plugin-2.dist
- python312Packages.mkdocs-git-revision-date-localized-plugin
- python312Packages.mkdocs-git-revision-date-localized-plugin.dist
- python312Packages.mkdocs-gitlab
- python312Packages.mkdocs-gitlab.dist
- python312Packages.mkdocs-glightbox
- python312Packages.mkdocs-glightbox.dist
- python312Packages.mkdocs-macros
- python312Packages.mkdocs-macros.dist
- python312Packages.mkdocs-markmap
- python312Packages.mkdocs-markmap.dist
- python312Packages.mkdocs-material
- python312Packages.mkdocs-material.dist
- python312Packages.mkdocs-mermaid2-plugin
- python312Packages.mkdocs-mermaid2-plugin.dist
- python312Packages.mkdocs-minify-plugin
- python312Packages.mkdocs-minify-plugin.dist
- python312Packages.mkdocs-redirects
- python312Packages.mkdocs-redirects.dist
- python312Packages.mkdocs-redoc-tag
- python312Packages.mkdocs-redoc-tag.dist
- python312Packages.mkdocs-rss-plugin
- python312Packages.mkdocs-rss-plugin.dist
- python312Packages.mkdocs-swagger-ui-tag
- python312Packages.mkdocs-swagger-ui-tag.dist
- python312Packages.mkdocstrings
- python312Packages.mkdocstrings-python
- python312Packages.mkdocstrings-python.dist
- python312Packages.mkdocstrings.dist
- python312Packages.neoteroi-mkdocs
- python312Packages.neoteroi-mkdocs.dist
- python312Packages.nlopt (python313Packages.nlopt)
- python312Packages.nlopt.doc (python313Packages.nlopt.doc)
- python312Packages.pyyaml-env-tag
- python312Packages.pyyaml-env-tag.dist
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.griffe
- python313Packages.griffe.dist
- python313Packages.mkdocs
- python313Packages.mkdocs-autolinks-plugin
- python313Packages.mkdocs-autolinks-plugin.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist
- python313Packages.mkdocs-drawio-file
- python313Packages.mkdocs-drawio-file.dist
- python313Packages.mkdocs-exclude
- python313Packages.mkdocs-exclude.dist
- python313Packages.mkdocs-git-authors-plugin
- python313Packages.mkdocs-git-authors-plugin.dist
- python313Packages.mkdocs-git-committers-plugin-2
- python313Packages.mkdocs-git-committers-plugin-2.dist
- python313Packages.mkdocs-git-revision-date-localized-plugin
- python313Packages.mkdocs-git-revision-date-localized-plugin.dist
- python313Packages.mkdocs-gitlab
- python313Packages.mkdocs-gitlab.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-macros
- python313Packages.mkdocs-macros.dist
- python313Packages.mkdocs-markmap
- python313Packages.mkdocs-markmap.dist
- python313Packages.mkdocs-material
- python313Packages.mkdocs-material.dist
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-mermaid2-plugin.dist
- python313Packages.mkdocs-redirects
- python313Packages.mkdocs-redirects.dist
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-redoc-tag.dist
- python313Packages.mkdocs-rss-plugin
- python313Packages.mkdocs-rss-plugin.dist
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.mkdocs-swagger-ui-tag.dist
- python313Packages.mkdocs.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python313Packages.neoteroi-mkdocs
- python313Packages.neoteroi-mkdocs.dist
- python313Packages.pyyaml-env-tag
- python313Packages.pyyaml-env-tag.dist

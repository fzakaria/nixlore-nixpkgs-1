From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] python312Packages.js2py: mark insecure
Date: Thu, 17 Oct 2024 06:57:15 +0000
Message-ID: <349209.c2418701241@nixpkgs.nixlore.dev>
In-Reply-To: <349209@nixpkgs.nixlore.dev>
References: <349209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349209#issuecomment-2418701241
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 349209` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- khoj
- khoj.dist
- open-webui
- open-webui.dist
- python311Packages.cirq
- python311Packages.cirq-rigetti
- python311Packages.cirq-rigetti.dist
- python311Packages.cirq.dist

  4 packages failed to build:

- python311Packages.extract-msg
- python311Packages.extract-msg.dist
- python311Packages.rtfde
- python311Packages.rtfde.dist

  111 packages built:

- ansible (python311Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator (python311Packages.ansible-navigator)
- ansible-navigator.dist (python311Packages.ansible-navigator.dist)
- ansible.dist (python311Packages.ansible-core.dist)
- ansible_2_15
- ansible_2_15.dist
- beancount-black (python311Packages.beancount-black)
- beancount-black.dist (python311Packages.beancount-black.dist)
- beanhub-cli (python311Packages.beanhub-cli)
- beanhub-cli.dist (python311Packages.beanhub-cli.dist)
- charliecloud
- checkov
- checkov.dist
- gdtoolkit
- gdtoolkit.dist
- kargo
- kargo.dist
- ki
- ki.dist
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- molecule (python311Packages.molecule)
- molecule.dist (python311Packages.molecule.dist)
- nitrokey-app2
- nitrokey-app2.dist
- pdm
- pdm.dist
- pentestgpt
- pentestgpt.dist
- plots
- plots.dist
- pynitrokey (python311Packages.pynitrokey)
- pynitrokey.dist (python311Packages.pynitrokey.dist)
- pyocd (python311Packages.pyocd)
- pyocd.dist (python311Packages.pyocd.dist)
- python311Packages.aiohomekit
- python311Packages.aiohomekit.dist
- python311Packages.amarna
- python311Packages.amarna.dist
- python311Packages.ansible-compat
- python311Packages.ansible-compat.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.ansible-vault-rw
- python311Packages.ansible-vault-rw.dist
- python311Packages.awswrangler
- python311Packages.awswrangler.dist
- python311Packages.bc-python-hcl2
- python311Packages.bc-python-hcl2.dist
- python311Packages.beancount-parser
- python311Packages.beancount-parser.dist
- python311Packages.beanhub-import
- python311Packages.beanhub-import.dist
- python311Packages.canmatrix
- python311Packages.canmatrix.dist
- python311Packages.canopen
- python311Packages.canopen.dist
- python311Packages.cassandra-driver
- python311Packages.cassandra-driver.dist
- python311Packages.commentjson
- python311Packages.commentjson.dist
- python311Packages.dissect
- python311Packages.dissect-cobaltstrike
- python311Packages.dissect-cobaltstrike.dist
- python311Packages.dissect.dist
- python311Packages.dragonfly
- python311Packages.dragonfly.dist
- python311Packages.flake8-bugbear
- python311Packages.flake8-bugbear.dist
- python311Packages.gremlinpython
- python311Packages.gremlinpython.dist
- python311Packages.hypothesmith
- python311Packages.hypothesmith.dist
- python311Packages.langchain
- python311Packages.langchain.dist
- python311Packages.lark
- python311Packages.lark.dist
- python311Packages.ldfparser
- python311Packages.ldfparser.dist
- python311Packages.outlines
- python311Packages.outlines.dist
- python311Packages.pycep-parser
- python311Packages.pycep-parser.dist
- python311Packages.pyocd-pemicro
- python311Packages.pyocd-pemicro.dist
- python311Packages.pyquil
- python311Packages.pyquil.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.pytest-testinfra
- python311Packages.pytest-testinfra.dist
- python311Packages.python-ndn
- python311Packages.python-ndn.dist
- python311Packages.radish-bdd
- python311Packages.radish-bdd.dist
- python311Packages.resolvelib
- python311Packages.resolvelib.dist
- python311Packages.spsdk
- python311Packages.spsdk.dist
- sca2d
- sca2d.dist
- terraform-compliance
- terraform-compliance.dist

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.1.13 -> 0.1.15
Date: Sat, 20 Jan 2024 15:50:08 +0000
Message-ID: <282358.c1902141569@nixpkgs.nixlore.dev>
In-Reply-To: <282358@nixpkgs.nixlore.dev>
References: <282358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282358#issuecomment-1902141569
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 282358` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- napalm
- napalm.dist
- python311Packages.dependency-injector
- python311Packages.dependency-injector.dist
- python311Packages.napalm
- python311Packages.napalm-hp-procurve
- python311Packages.napalm-hp-procurve.dist
- python311Packages.napalm.dist
- python311Packages.ormar
- python311Packages.ormar.dist

  111 packages failed to build:

- ansible (python311Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible.dist (python311Packages.ansible-core.dist)
- ansible_2_14
- ansible_2_14.dist
- ansible_2_15
- ansible_2_15.dist
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- dyndnsc
- dyndnsc.dist
- emacsPackages.lsp-bridge
- etebase-server (python311Packages.etebase-server)
- irrd
- irrd.dist
- kargo
- kargo.dist
- maigret
- maigret.dist
- molecule (python311Packages.molecule)
- molecule.dist (python311Packages.molecule.dist)
- nbqa
- nbqa.dist
- parsedmarc (python311Packages.parsedmarc)
- parsedmarc.dist (python311Packages.parsedmarc.dist)
- python311Packages.aioprometheus
- python311Packages.aioprometheus.dist
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-compat.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.ansible-vault-rw
- python311Packages.ansible-vault-rw.dist
- python311Packages.ansible.dist
- python311Packages.aria2p
- python311Packages.aria2p.dist
- python311Packages.fastapi
- python311Packages.fastapi-mail
- python311Packages.fastapi-mail.dist
- python311Packages.fastapi.dist
- python311Packages.fschat
- python311Packages.fschat.dist
- python311Packages.geoip2
- python311Packages.geoip2.dist
- python311Packages.gradio
- python311Packages.gradio-client
- python311Packages.gradio-client.dist
- python311Packages.gradio-pdf
- python311Packages.gradio-pdf.dist
- python311Packages.gradio.dist
- python311Packages.imia
- python311Packages.imia.dist
- python311Packages.json-logging
- python311Packages.json-logging.dist
- python311Packages.manifest-ml
- python311Packages.manifest-ml.dist
- python311Packages.mocket
- python311Packages.mocket.dist
- python311Packages.pgvector
- python311Packages.pgvector.dist
- python311Packages.pydantic-settings
- python311Packages.pydantic-settings.dist
- python311Packages.pyhanko
- python311Packages.pyhanko.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.pytest-examples
- python311Packages.pytest-examples.dist
- python311Packages.pytest-testinfra
- python311Packages.pytest-testinfra.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.slack-bolt
- python311Packages.slack-bolt.dist
- python311Packages.slowapi
- python311Packages.slowapi.dist
- python311Packages.sopel
- python311Packages.sopel.dist
- python311Packages.sqlmodel
- python311Packages.sqlmodel.dist
- python311Packages.strawberry-graphql
- python311Packages.strawberry-graphql.dist
- ttp (python311Packages.ttp)
- ttp.dist (python311Packages.ttp.dist)
- python311Packages.unstructured-api-tools
- python311Packages.unstructured-api-tools.dist
- python311Packages.xhtml2pdf
- python311Packages.xhtml2pdf.dist
- python311Packages.xsdata
- python311Packages.xsdata.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- ruff
- ruff-lsp
- ruff-lsp.dist
- sasview
- sasview.dist
- soco-cli
- soco-cli.dist
- spotdl
- spotdl.dist
- strictdoc
- strictdoc.dist
- theharvester
- theharvester.dist

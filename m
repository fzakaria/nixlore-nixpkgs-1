From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-apidoc: add missing pbr dependency
Date: Sat, 12 Dec 2026 01:01:06 +0000
Message-ID: <601105.c7640716646@nixpkgs.nixlore.dev>
In-Reply-To: <601105@nixpkgs.nixlore.dev>
References: <601105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601105#issuecomment-7640716646
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601105`
Commit: [`9ed3b2d0cefcd776927ecee9461f441b4ffa1d5d`](https://github.com/NixOS/nixpkgs/commit/9ed3b2d0cefcd776927ecee9461f441b4ffa1d5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ed3b2d0cefcd776927ecee9461f441b4ffa1d5d..pull/601105/head))
Merge: [`28b7aa9433293b98770d5134558d3919640355fb`](https://github.com/NixOS/nixpkgs/commit/28b7aa9433293b98770d5134558d3919640355fb)

Triggered by @keenanweaver (37268985)
Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/48907416857/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- python314Packages.otcextensions
- python313Packages.otcextensions
:white_check_mark: 44 packages built:

- barbicanclient
- ironicclient
- amberol
- heatclient
- neutronclient
- openstackclient
- magnumclient
- mistralclient
- openstackclient-full
- python313Packages.python-designateclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-barbicanclient
- python313Packages.python-magnumclient
- python313Packages.python-mistralclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-neutronclient
- python313Packages.python-watcherclient
- python313Packages.reuse
- python313Packages.sphinxcontrib-apidoc
- python313Packages.python-troveclient
- python314Packages.python-barbicanclient
- python314Packages.python-designateclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-magnumclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.reuse
- python314Packages.sphinxcontrib-apidoc
- reuse
- swiftclient
- watcherclient
- troveclient
- sbomnix

---
### `aarch64-linux`
:x: 2 packages failed to build:

- python313Packages.otcextensions
- python314Packages.otcextensions
:white_check_mark: 44 packages built:

- barbicanclient
- heatclient
- ironicclient
- amberol
- magnumclient
- mistralclient
- openstackclient
- openstackclient-full
- neutronclient
- python313Packages.python-barbicanclient
- python313Packages.python-designateclient
- python313Packages.python-ironicclient
- python313Packages.python-heatclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-magnumclient
- python313Packages.python-watcherclient
- python313Packages.reuse
- python313Packages.sphinxcontrib-apidoc
- python314Packages.python-barbicanclient
- python314Packages.python-designateclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-magnumclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.reuse
- python314Packages.sphinxcontrib-apidoc
- reuse
- swiftclient
- troveclient
- watcherclient
- python313Packages.python-troveclient
- sbomnix

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- python313Packages.otcextensions
- python314Packages.otcextensions
:white_check_mark: 43 packages built:

- barbicanclient
- heatclient
- ironicclient
- magnumclient
- mistralclient
- neutronclient
- openstackclient
- openstackclient-full
- python313Packages.python-barbicanclient
- python313Packages.python-designateclient
- python313Packages.python-heatclient
- python313Packages.python-ironicclient
- python313Packages.python-magnumclient
- python313Packages.python-mistralclient
- python313Packages.python-neutronclient
- python313Packages.python-novaclient
- python313Packages.python-octaviaclient
- python313Packages.python-openstackclient
- python313Packages.python-swiftclient
- python313Packages.python-troveclient
- python313Packages.python-watcherclient
- python313Packages.reuse
- python313Packages.sphinxcontrib-apidoc
- python314Packages.python-barbicanclient
- python314Packages.python-designateclient
- python314Packages.python-heatclient
- python314Packages.python-ironicclient
- python314Packages.python-magnumclient
- python314Packages.python-mistralclient
- python314Packages.python-neutronclient
- python314Packages.python-novaclient
- python314Packages.python-octaviaclient
- python314Packages.python-openstackclient
- python314Packages.python-swiftclient
- python314Packages.python-troveclient
- python314Packages.python-watcherclient
- python314Packages.reuse
- python314Packages.sphinxcontrib-apidoc
- reuse
- sbomnix
- swiftclient
- troveclient
- watcherclient

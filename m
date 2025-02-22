From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: migrate to pythonRelaxDepsHook
Date: Sat, 22 Feb 2025 20:39:21 +0000
Message-ID: <383991.c2676385806@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991#issuecomment-2676385806
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383991`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- python312Packages.cirq
- python312Packages.cirq-google
- python312Packages.cirq-google.dist
- python312Packages.cirq-rigetti
- python312Packages.cirq-rigetti.dist
- python312Packages.cirq.dist
- python312Packages.cypherpunkpay
- python312Packages.cypherpunkpay.dist
- python312Packages.stim
- python312Packages.stim.dist
- python313Packages.cirq
- python313Packages.cirq-google
- python313Packages.cirq-google.dist
- python313Packages.cirq-rigetti
- python313Packages.cirq-rigetti.dist
- python313Packages.cirq.dist
- python313Packages.cypherpunkpay
- python313Packages.cypherpunkpay.dist
- python313Packages.dataclasses-serialization
- python313Packages.dataclasses-serialization.dist
- python313Packages.more-properties
- python313Packages.more-properties.dist
- python313Packages.stim
- python313Packages.stim.dist

  :white_check_mark: 71 packages built:

- altdns
- altdns.dist
- creds
- creds.dist
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- home-assistant-component-tests.hive
- pass-secret-service
- pass-secret-service.dist
- pentestgpt
- pentestgpt.dist
- printrun
- printrun.dist
- pylode
- pylode.dist
- pypass (python312Packages.pypass)
- pypass.dist (python312Packages.pypass.dist)
- python312Packages.cirq-aqt
- python312Packages.cirq-aqt.dist
- python312Packages.cirq-core
- python312Packages.cirq-core.dist
- python312Packages.cirq-ionq
- python312Packages.cirq-ionq.dist
- python312Packages.cirq-pasqal
- python312Packages.cirq-pasqal.dist
- python312Packages.cirq-web
- python312Packages.cirq-web.dist
- python312Packages.dataclasses-serialization
- python312Packages.dataclasses-serialization.dist
- python312Packages.intake
- python312Packages.intake-parquet
- python312Packages.intake-parquet.dist
- python312Packages.intake.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.monero
- python312Packages.monero.dist
- python312Packages.more-properties
- python312Packages.more-properties.dist
- python312Packages.openshift
- python312Packages.openshift.dist
- python312Packages.pyhiveapi
- python312Packages.pyhiveapi.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python313Packages.cirq-aqt
- python313Packages.cirq-aqt.dist
- python313Packages.cirq-core
- python313Packages.cirq-core.dist
- python313Packages.cirq-ionq
- python313Packages.cirq-ionq.dist
- python313Packages.cirq-pasqal
- python313Packages.cirq-pasqal.dist
- python313Packages.cirq-web
- python313Packages.cirq-web.dist
- python313Packages.intake
- python313Packages.intake-parquet
- python313Packages.intake-parquet.dist
- python313Packages.intake.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.monero
- python313Packages.monero.dist
- python313Packages.openshift
- python313Packages.openshift.dist
- python313Packages.pyhiveapi
- python313Packages.pyhiveapi.dist
- python313Packages.pypass
- python313Packages.pypass.dist
- tauon
- tauon.dist

---
### `aarch64-linux`

  :x: 24 packages failed to build:

- python312Packages.cirq
- python312Packages.cirq-google
- python312Packages.cirq-google.dist
- python312Packages.cirq-rigetti
- python312Packages.cirq-rigetti.dist
- python312Packages.cirq.dist
- python312Packages.cypherpunkpay
- python312Packages.cypherpunkpay.dist
- python312Packages.stim
- python312Packages.stim.dist
- python313Packages.cirq
- python313Packages.cirq-google
- python313Packages.cirq-google.dist
- python313Packages.cirq-rigetti
- python313Packages.cirq-rigetti.dist
- python313Packages.cirq.dist
- python313Packages.cypherpunkpay
- python313Packages.cypherpunkpay.dist
- python313Packages.dataclasses-serialization
- python313Packages.dataclasses-serialization.dist
- python313Packages.more-properties
- python313Packages.more-properties.dist
- python313Packages.stim
- python313Packages.stim.dist

  :white_check_mark: 71 packages built:

- altdns
- altdns.dist
- creds
- creds.dist
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- home-assistant-component-tests.hive
- pass-secret-service
- pass-secret-service.dist
- pentestgpt
- pentestgpt.dist
- printrun
- printrun.dist
- pylode
- pylode.dist
- pypass (python312Packages.pypass)
- pypass.dist (python312Packages.pypass.dist)
- python312Packages.cirq-aqt
- python312Packages.cirq-aqt.dist
- python312Packages.cirq-core
- python312Packages.cirq-core.dist
- python312Packages.cirq-ionq
- python312Packages.cirq-ionq.dist
- python312Packages.cirq-pasqal
- python312Packages.cirq-pasqal.dist
- python312Packages.cirq-web
- python312Packages.cirq-web.dist
- python312Packages.dataclasses-serialization
- python312Packages.dataclasses-serialization.dist
- python312Packages.intake
- python312Packages.intake-parquet
- python312Packages.intake-parquet.dist
- python312Packages.intake.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.monero
- python312Packages.monero.dist
- python312Packages.more-properties
- python312Packages.more-properties.dist
- python312Packages.openshift
- python312Packages.openshift.dist
- python312Packages.pyhiveapi
- python312Packages.pyhiveapi.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python313Packages.cirq-aqt
- python313Packages.cirq-aqt.dist
- python313Packages.cirq-core
- python313Packages.cirq-core.dist
- python313Packages.cirq-ionq
- python313Packages.cirq-ionq.dist
- python313Packages.cirq-pasqal
- python313Packages.cirq-pasqal.dist
- python313Packages.cirq-web
- python313Packages.cirq-web.dist
- python313Packages.intake
- python313Packages.intake-parquet
- python313Packages.intake-parquet.dist
- python313Packages.intake.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.monero
- python313Packages.monero.dist
- python313Packages.openshift
- python313Packages.openshift.dist
- python313Packages.pyhiveapi
- python313Packages.pyhiveapi.dist
- python313Packages.pypass
- python313Packages.pypass.dist
- tauon
- tauon.dist

---
### `x86_64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- pass-secret-service
- pass-secret-service.dist
- pypass
- pypass.dist
- python312Packages.pypass
- python312Packages.pypass.dist
- python313Packages.pypass
- python313Packages.pypass.dist

  :x: 24 packages failed to build:

- python312Packages.cirq
- python312Packages.cirq-google
- python312Packages.cirq-google.dist
- python312Packages.cirq-rigetti
- python312Packages.cirq-rigetti.dist
- python312Packages.cirq.dist
- python312Packages.cypherpunkpay
- python312Packages.cypherpunkpay.dist
- python312Packages.stim
- python312Packages.stim.dist
- python313Packages.cirq
- python313Packages.cirq-google
- python313Packages.cirq-google.dist
- python313Packages.cirq-rigetti
- python313Packages.cirq-rigetti.dist
- python313Packages.cirq.dist
- python313Packages.cypherpunkpay
- python313Packages.cypherpunkpay.dist
- python313Packages.dataclasses-serialization
- python313Packages.dataclasses-serialization.dist
- python313Packages.more-properties
- python313Packages.more-properties.dist
- python313Packages.stim
- python313Packages.stim.dist

  :white_check_mark: 60 packages built:

- altdns
- altdns.dist
- creds
- creds.dist
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- pentestgpt
- pentestgpt.dist
- pylode
- pylode.dist
- python312Packages.cirq-aqt
- python312Packages.cirq-aqt.dist
- python312Packages.cirq-core
- python312Packages.cirq-core.dist
- python312Packages.cirq-ionq
- python312Packages.cirq-ionq.dist
- python312Packages.cirq-pasqal
- python312Packages.cirq-pasqal.dist
- python312Packages.cirq-web
- python312Packages.cirq-web.dist
- python312Packages.dataclasses-serialization
- python312Packages.dataclasses-serialization.dist
- python312Packages.intake
- python312Packages.intake-parquet
- python312Packages.intake-parquet.dist
- python312Packages.intake.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.monero
- python312Packages.monero.dist
- python312Packages.more-properties
- python312Packages.more-properties.dist
- python312Packages.openshift
- python312Packages.openshift.dist
- python312Packages.pyhiveapi
- python312Packages.pyhiveapi.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python313Packages.cirq-aqt
- python313Packages.cirq-aqt.dist
- python313Packages.cirq-core
- python313Packages.cirq-core.dist
- python313Packages.cirq-ionq
- python313Packages.cirq-ionq.dist
- python313Packages.cirq-pasqal
- python313Packages.cirq-pasqal.dist
- python313Packages.cirq-web
- python313Packages.cirq-web.dist
- python313Packages.intake
- python313Packages.intake-parquet
- python313Packages.intake-parquet.dist
- python313Packages.intake.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.monero
- python313Packages.monero.dist
- python313Packages.openshift
- python313Packages.openshift.dist
- python313Packages.pyhiveapi
- python313Packages.pyhiveapi.dist

---
### `aarch64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- pass-secret-service
- pass-secret-service.dist
- pypass
- pypass.dist
- python312Packages.pypass
- python312Packages.pypass.dist
- python313Packages.pypass
- python313Packages.pypass.dist

  :x: 24 packages failed to build:

- python312Packages.cirq
- python312Packages.cirq-google
- python312Packages.cirq-google.dist
- python312Packages.cirq-rigetti
- python312Packages.cirq-rigetti.dist
- python312Packages.cirq.dist
- python312Packages.cypherpunkpay
- python312Packages.cypherpunkpay.dist
- python312Packages.stim
- python312Packages.stim.dist
- python313Packages.cirq
- python313Packages.cirq-google
- python313Packages.cirq-google.dist
- python313Packages.cirq-rigetti
- python313Packages.cirq-rigetti.dist
- python313Packages.cirq.dist
- python313Packages.cypherpunkpay
- python313Packages.cypherpunkpay.dist
- python313Packages.dataclasses-serialization
- python313Packages.dataclasses-serialization.dist
- python313Packages.more-properties
- python313Packages.more-properties.dist
- python313Packages.stim
- python313Packages.stim.dist

  :white_check_mark: 60 packages built:

- altdns
- altdns.dist
- creds
- creds.dist
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- pentestgpt
- pentestgpt.dist
- pylode
- pylode.dist
- python312Packages.cirq-aqt
- python312Packages.cirq-aqt.dist
- python312Packages.cirq-core
- python312Packages.cirq-core.dist
- python312Packages.cirq-ionq
- python312Packages.cirq-ionq.dist
- python312Packages.cirq-pasqal
- python312Packages.cirq-pasqal.dist
- python312Packages.cirq-web
- python312Packages.cirq-web.dist
- python312Packages.dataclasses-serialization
- python312Packages.dataclasses-serialization.dist
- python312Packages.intake
- python312Packages.intake-parquet
- python312Packages.intake-parquet.dist
- python312Packages.intake.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.monero
- python312Packages.monero.dist
- python312Packages.more-properties
- python312Packages.more-properties.dist
- python312Packages.openshift
- python312Packages.openshift.dist
- python312Packages.pyhiveapi
- python312Packages.pyhiveapi.dist
- python312Packages.python-octaviaclient
- python312Packages.python-octaviaclient.dist
- python313Packages.cirq-aqt
- python313Packages.cirq-aqt.dist
- python313Packages.cirq-core
- python313Packages.cirq-core.dist
- python313Packages.cirq-ionq
- python313Packages.cirq-ionq.dist
- python313Packages.cirq-pasqal
- python313Packages.cirq-pasqal.dist
- python313Packages.cirq-web
- python313Packages.cirq-web.dist
- python313Packages.intake
- python313Packages.intake-parquet
- python313Packages.intake-parquet.dist
- python313Packages.intake.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.monero
- python313Packages.monero.dist
- python313Packages.openshift
- python313Packages.openshift.dist
- python313Packages.pyhiveapi
- python313Packages.pyhiveapi.dist

From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] azure-cli: remove unnecessary pins
Date: Sat, 13 Jul 2024 14:50:56 +0000
Message-ID: <326840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326840
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* azure-cli:
  - remove unnecessary pins
  - refresh dependencies list
  - add meta.downloadPage to azure-cli-core and azure-cli-telemetry
  - remove nested with in meta
  - add generate-extensions routine
* python3Packages.azure-monitor-query: init 1.3.0

I'm not aware this is breaking something. But if it happens to break, this information will be important to improve the documentation of package by including the reasoning why such ad-hoc dependency exist. What is more likely to happen is, some inner package to have some dependency missing. But then, it has to be fixed there.

CC @katexochen

---
GitHub: https://github.com/NixOS/nixpkgs/pull/326840
base-commit: afbd9afe77e39a3daad272100e6c15968477ad18

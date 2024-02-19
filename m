From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: namespace confusion: OCI containers / Oracle Cloud Infrastructure
Date: Mon, 19 Feb 2024 11:32:01 +0000
Message-ID: <289949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289949
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[Commit 362d1d6](https://github.com/NixOS/nixpkgs/commit/362d1d6218e04aad7d9bbf93227d227666f29e6d) introduced container image configuration for Oracle Cloud Infrastructure, but also used the "oci" prefix for its relevant files, already used to describe [OCI containers](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/virtualisation/oci-containers.nix).

This creates unnecessary confusion.

Considering that namespace is already used for [Open Container Initiative (OCI) containers](https://search.nixos.org/options?channel=unstable&show=virtualisation.oci-containers.containers&from=0&size=50&sort=relevance&type=packages&query=oci-containers), i suggest we rename these files and directories to use the `oracle-cloud-infra-` prefix, for instance.

### Notify maintainers
@thiagokokada @ilian @pbsds

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289949

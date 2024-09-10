From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/upower: Switch to RFC 42 settings
Date: Tue, 10 Sep 2024 22:00:16 +0000
Message-ID: <341107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341107
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the set of setting keys is hardcoded in the module, requiring us to mirror the upstream settings schema in the NixOS module. We should switch to https://github.com/NixOS/rfcs/pull/42, which would allow us to get rid of the schema, reducing the maintenance burden.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341107

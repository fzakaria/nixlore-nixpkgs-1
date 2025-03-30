From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gprbuild-boot: disable PIE hardening
Date: Sun, 30 Mar 2025 13:35:44 +0000
Message-ID: <394614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394614
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this is mostly a no-op at the moment. #205031

This particular error message is usually fixable, but the build system used here is inscrutable to me. So just disable PIE for now.

Full log https://paste.fliegendewurst.eu/T7Ie-d.log

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/394614
base-commit: f1e64b53b2ebe304cdb4cd24bdcbeb9607da552a

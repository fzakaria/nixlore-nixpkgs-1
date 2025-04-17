From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openbao: build with UI
Date: Thu, 17 Apr 2025 14:06:09 +0000
Message-ID: <399473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399473
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenBao v2.2.0 comes with webUI but it's not built by default. The [derivation](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/op/openbao/package.nix) must be updated according to https://openbao.org/docs/contributing/packaging/#ui-release

The question is whether to include it by default or make it an option.

I'll try to come up with a PR soon :tm: but no promises at this point so if anyone wants to have a go, go ahead.

fyi @brianmay

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399473

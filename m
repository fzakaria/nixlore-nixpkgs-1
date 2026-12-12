From: "vv01f" <vv01f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cozy: fix album artwork sizing
Date: Sat, 12 Dec 2026 15:00:27 +0000
Message-ID: <601389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601389
X-GitHub-Login: vv01f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212150027.XiTYAGWfiIcM8I8fcPnvn65q1oiai_uKjAX8Bdw4o0w@z>

## cozy: fix album artwork sizing

Backport of the fix for a minor but annoying bug as in upstream PR [geigi/cozy#1050](https://github.com/geigi/cozy/pull/1050) to the currently packaged Cozy version (1.3.0).

The original upstream change targets a newer source layout. This patch adapts the fix to the older Python implementation in `cozy/ui/widgets/album_element.py` as shown in [issue 1058](https://github.com/geigi/cozy/issues/1058).

### Testing

- [x] Built the package successfully.
- [x] Tested the application locally.
- [ ] Tested on additional platforms.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601389
base-commit: 32e5dff1f1177321ecb48a51f881ff871328b4d6

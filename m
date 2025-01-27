From: "OleMussmann" <OleMussmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doc: Clarify conditions for rust packages in nixpkgs
Date: Mon, 27 Jan 2025 09:12:39 +0000
Message-ID: <377257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377257
X-GitHub-Login: OleMussmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [rust section](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md) of the documentation mentions that Import From Derivation (IFD) is not allowed in `nixpkgs`. It also helpfully points out, that this rules out certain frameworks like [oxalica's Rust overlay](https://github.com/oxalica/rust-overlay) and [fenix](https://github.com/nix-community/fenix). What's missing, though, is that the same holds true for [importing a `Cargo.lock` file](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file).

It would be helpful to have the do's and don'ts  for getting your rust package into `nixpkgs` clearly explained, in a single place in the rust section document.

The [contributing guideline](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md) points out, that all non-reference documentation should be added to https://nix.dev/ instead. It is not clear to me where the above proposed clarification should be added to. Does it belong to "references"? Should it go to "nix.dev"? I'm happy to contribute a PR to the https://nixos.org/manual, but I'm not knowledgeable enough to start a whole new chapter on https://nix.dev, since it does not have any Rust content yet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377257

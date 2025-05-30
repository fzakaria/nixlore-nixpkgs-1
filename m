From: "caldetas" <caldetas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/seafile: update outdated https links in package metadata
Date: Fri, 30 May 2025 13:35:15 +0000
Message-ID: <412349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412349
X-GitHub-Login: caldetas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR updates outdated or broken Seafile documentation links in the package metadata (`description`, `longDescription`, etc.).

The previous links pointed to deprecated or missing pages. These have been replaced with the current Seafile manual URLs at `https://manual.seafile.com/`.

This improves the accuracy of the metadata and helps users find relevant documentation more easily.

## Things done

- [x] Updated metadata only (no package rebuild required)
- [x] Verified that all new links are correct and accessible
- [ ] Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` (not required for meta-only changes)

No release notes or functional testing required for this type of change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/412349
base-commit: eeef298f00f9afa4992f27798e06630ddeb89e41

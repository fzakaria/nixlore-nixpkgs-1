From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xen: make the EFI build mandatory, fix XSA 462 description
Date: Thu, 10 Oct 2024 21:59:34 +0000
Message-ID: <347810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347810
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As binutils-efi no longer exists, there's no longer any reason to have the withEFI flag. All supported builds should also build xen.efi.

## Things done

- [x] No rebuilds: we're already building with EFI enabled and the description is only appended to a `meta` attribute.
- [x] No release notes: change is minor.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/347810
base-commit: 0b4d07d75e3baccf90c4766fead9ca6e24ce1741

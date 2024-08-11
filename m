From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: `meta.citation` field
Date: Sun, 11 Aug 2024 22:18:00 +0000
Message-ID: <334001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334001
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Lots of open source software (particularly software coming out of a lab) has a repository or paper that should be cited when the software is used in an academic context, not as part of its license, but due to common academic codes.

## Proposed Solution

I would like an additional field to be added, `meta.citation`, that contains a [citation.js](https://citation.js.org/)-parseable string or object.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334001

From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace natural language type descriptions by simple syntax rendered with links to docs
Date: Sun, 24 Dec 2023 18:50:46 +0000
Message-ID: <276523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276523
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module system `types` have a `.description` field for use in documentation, but some of the more intricate types are hard to describe in natural language, and pasting together a readable noun phrase is non-trivial.

Instead, we could generate markdown with links that point to the relevant sections in the Nixpkgs manual or elsewhere.

-----

> This does seem to go a bit out of hand though,

If we can't handle the "complexity" of `descriptionClass`, we must avoid natural language descriptions, and instead insist on documenting the details with links to documentation.
That might be better.

> it feels like an ad-hoc system without much foundation that just gets extended with bits when necessary.

Are you describing natural language?

> I wouldn't be surprised if more edge cases need to be patched.

Me neither, but it's somewhat rare, it seems.


_Originally posted in https://github.com/NixOS/nixpkgs/issues/276271#issuecomment-1868575164_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276523

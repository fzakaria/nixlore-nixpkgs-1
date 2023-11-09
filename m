From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `lib.fileset.empty` feature request
Date: Thu, 09 Nov 2023 01:01:05 +0000
Message-ID: <266366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266366
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be useful to have a `lib.fileset.empty`, a [file set](https://nixos.org/manual/nixpkgs/unstable/#sec-fileset) containing no files, maybe for
- Third-party functions returning file sets like
- A default value when folding over a list of no elements in user code

Though I haven't really encountered a good use case for it, we might not need it.
However it would be trivial to add, all the code is already there, just needs to be exposed.

If somebody needs this, please :+1: and explain your use case.

This issue is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266366

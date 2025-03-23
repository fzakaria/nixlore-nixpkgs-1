From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] endless-sky: 0.10.10 -> 0.10.12
Date: Sun, 23 Mar 2025 17:57:48 +0000
Message-ID: <388189.c2746340232@nixpkgs.nixlore.dev>
In-Reply-To: <388189@nixpkgs.nixlore.dev>
References: <388189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388189#issuecomment-2746340232
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
applying patch /nix/store/fayh6n9q10d9mj5hi1impygrc9q2nk4v-fixes.patch
patching file SConstruct
Hunk #1 succeeded at 196 with fuzz 1 (offset 141 lines).
patching file source/Files.cpp
patch: **** malformed patch at line 54:         dataPath = resources + "data/";
```
The easiest way to create a correct patch is to `git checkout` the source code, make the changes, and run `git diff > the-patch.patch`.

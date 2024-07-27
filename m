From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.python-mapnik: drop nose dependency
Date: Sat, 27 Jul 2024 16:13:46 +0000
Message-ID: <330432.c2254190125@nixpkgs.nixlore.dev>
In-Reply-To: <330432@nixpkgs.nixlore.dev>
References: <330432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330432#issuecomment-2254190125
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to lateset commit seems to cause trouble with the patches:
```
source root is source
calling 'postUnpack' function hook '_ensureNewerSources'
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/test/visual.py
Running phase: patchPhase
applying patch /nix/store/5hajf0pbx3grazw5b3s166xasfwbal9f-find-libmapnik.patch
patching file build.py
patching file setup.py
Hunk #1 FAILED at 118.
1 out of 1 hunk FAILED -- saving rejects to file setup.py.rej
```

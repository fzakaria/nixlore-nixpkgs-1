From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: fix broken aarch64 build due to missing plugin test
Date: Wed, 27 Dec 2023 04:09:51 +0000
Message-ID: <277032.c1869930111@nixpkgs.nixlore.dev>
In-Reply-To: <277032@nixpkgs.nixlore.dev>
References: <277032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277032#issuecomment-1869930111
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of a failing Hydra build: https://hydra.nixos.org/build/244648745
Hydra log: https://hydra.nixos.org/build/244648745/nixlog/1

Relevant log excerpt:
```
build succeeded.

The manual pages are in .sphinx/man/man.
Running phase: installSphinxPhase
Executing installSphinxPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
Disabled tests path "test/test_absubmit.py" does not exist. Aborting
```

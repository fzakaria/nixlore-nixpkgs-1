From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tests: eval and build more tests
Date: Sat, 10 May 2025 19:18:53 +0000
Message-ID: <405702.c2869119643@nixpkgs.nixlore.dev>
In-Reply-To: <405702@nixpkgs.nixlore.dev>
References: <405702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405702#issuecomment-2869119643
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you test this btw, just running `ci/eval`? Or did you spin up a Hydra? (Just curious.)

`ci/eval`, manual building of tests and a script to find wich attrsets are not being evaled.

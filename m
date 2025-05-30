From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] galene-*: init
Date: Fri, 30 May 2025 19:02:13 +0000
Message-ID: <402267.c2923242299@nixpkgs.nixlore.dev>
In-Reply-To: <402267@nixpkgs.nixlore.dev>
References: <402267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402267#issuecomment-2923242299
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased to resolve merge conflict.

CI will likely have an aarch64-linux failure in the VM tests. The aarch64-linux OfBorg runner is ~~kinda bad~~ struggling with performance, especially when it comes to using OCR, which is a very whimsical and heavy-to-run tool…

I can prolly get that CI green, but it may need some fiddling arround and additions of silly safety sleeps to optimise the OCR runs…

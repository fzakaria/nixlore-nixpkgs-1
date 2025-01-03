From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Remove test & runtime dependencies from build time closure tracking issue
Date: Fri, 03 Jan 2025 05:05:41 +0000
Message-ID: <272178.c2568698612@nixpkgs.nixlore.dev>
In-Reply-To: <272178@nixpkgs.nixlore.dev>
References: <272178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272178#issuecomment-2568698612
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone interested in tackling this going forward:
I don't believe in the incremental approach I tried here any more. Both for technical and social reasons.

See https://pyproject-nix.github.io/pyproject.nix/build.html for my take on Pythonic Nix builders that fixes the problems described in this issue and many more.
This effort is fundamentally incompatible with what nixpkgs is doing.

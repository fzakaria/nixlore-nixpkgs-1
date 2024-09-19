From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mupdf: 1.24.8 -> 1.24.9, fixes
Date: Thu, 19 Sep 2024 02:42:11 +0000
Message-ID: <342894.c2359864613@nixpkgs.nixlore.dev>
In-Reply-To: <342894@nixpkgs.nixlore.dev>
References: <342894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342894#issuecomment-2359864613
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cross-compilation error is gone, and I think the issue may be that the python interface build is missing `python3Packages.libclang`.

`python3Packages.libclang` is present (see [here](https://github.com/NixOS/nixpkgs/pull/342894/files#diff-5a5a41db2d1a1036fc1552ca1f7b47078835e015f7426a57f95bc395e119dbdeR107))

> 2. `nix-build -A python311Packages.pymudf` is what I'm running.

Ah! I'd only tested `python3Packages.pymupdf` (which is `python312Packages.pymupdf`), not the Python 3.11 version. I'll see if I can poke at it tomorrow morning and figure it out (it's late here and I'm about to sleep), thank you :)

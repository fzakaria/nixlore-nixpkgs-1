From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Slow dynamic linker resolution of shared libraries
Date: Mon, 23 Dec 2024 17:24:27 +0000
Message-ID: <367683.c2560063481@nixpkgs.nixlore.dev>
In-Reply-To: <367683@nixpkgs.nixlore.dev>
References: <367683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367683#issuecomment-2560063481
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess patching `pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py` to move dependencies from `--set-rpath` to `--replace-needed` should work. I'm waiting for feedback before making a PR.

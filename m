From: "gzagatti" <gzagatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.debugpy
Date: Thu, 01 Feb 2024 03:16:12 +0000
Message-ID: <285393.c1920424538@nixpkgs.nixlore.dev>
In-Reply-To: <285393@nixpkgs.nixlore.dev>
References: <285393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285393#issuecomment-1920424538
X-GitHub-Login: gzagatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was the one who opened the issue with Home Manager.

I had installed jupyterlab with python 3.10 and had no idea that nix support had moved to 3.11. However, I find a bit of an overkill to specify which python version I need, when at the end of the day I just want a package that was written in python. Is there a workaround to always pick the python package with the version currently supported by nixpkgs?

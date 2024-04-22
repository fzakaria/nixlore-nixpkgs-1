From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] rocmPackages: use compressed device binaries to save space
Date: Mon, 22 Apr 2024 12:52:40 +0000
Message-ID: <305920.c2069321952@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920#issuecomment-2069321952
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That might be it, so let's wait for 3.29.2 to land and then do a re-run of the tests.
```
➜  nixpkgs git:(db176ef1d654) ✗ nix run .#cmake -- --version
warning: Git tree '/home/ulrik/.cache/nixpkgs-review/pr-305920/nixpkgs' is dirty
cmake version 3.29.1

CMake suite maintained and supported by Kitware (kitware.com/cmake)
```
Or I can try to cherry-pick that commit tomorrow and see if things builds etc.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {lib,python3Packages.}ndtypes: add `dev` output
Date: Sat, 18 Nov 2023 23:49:29 +0000
Message-ID: <268337.r1738501897@nixpkgs.nixlore.dev>
In-Reply-To: <268337@nixpkgs.nixlore.dev>
References: <268337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268337#pullrequestreview-1738501897
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for fixing this!

Should the splits be in the two python modules and leave the libndtypes unsplit? that would be symmetrical  python-modules/xnd and python-modules/gumath. not splitting python-modules/xnd leaves very common named files `util.h` and `docstrings.h` to potentially conflict when users add the module to the python environment as you discovered.

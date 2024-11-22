From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: Build as a standalone without Python
Date: Fri, 22 Nov 2024 16:59:02 +0000
Message-ID: <358029.r2455075925@nixpkgs.nixlore.dev>
In-Reply-To: <358029@nixpkgs.nixlore.dev>
References: <358029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358029#pullrequestreview-2455075925
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just change your development shell expression to use `python312.pkgs.ruff` (or whichever version of python you might want) and not just `ruff`? 
I'm not sure I follow the problem here.

The upstream project intends for ruff to be built using maturin. Here you're duplicating the build to make another one that won't use maturin.

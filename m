From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymatgen: 2022.3.29 -> 2024.2.23, enable tests
Date: Sat, 02 Mar 2024 12:33:24 +0000
Message-ID: <291386.c1974785236@nixpkgs.nixlore.dev>
In-Reply-To: <291386@nixpkgs.nixlore.dev>
References: <291386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291386#issuecomment-1974785236
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crashes on x86_64-darwin the same, so we can simplify `meta.broken`.

Anyway: make sure to use a versioned package set (e.g. `python311Packages`), because ofborg will not build `python3Packagses`.

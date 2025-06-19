From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mumps: 5.7.3->5.8.0
Date: Thu, 19 Jun 2025 23:15:38 +0000
Message-ID: <414327.c2989361366@nixpkgs.nixlore.dev>
In-Reply-To: <414327@nixpkgs.nixlore.dev>
References: <414327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414327#issuecomment-2989361366
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

legacyPackages.aarch64-darwin.python312Packages.{adios2,fenics-dolfinx} was broken since the latest 5-30 staging-next been merged to master branch.

Fix: python{312,313}Packages.firedrake are not broken on darwin platform

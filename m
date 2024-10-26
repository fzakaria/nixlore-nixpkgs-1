From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mumps: refactor coin-or-mumps related code while keeping compatible.
Date: Sat, 26 Oct 2024 00:35:13 +0000
Message-ID: <350824.c2439084789@nixpkgs.nixlore.dev>
In-Reply-To: <350824@nixpkgs.nixlore.dev>
References: <350824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350824#issuecomment-2439084789
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am going to create a separate mumps-par built with mpi and scalapack cause the dependecy scalapack is broken on darwin. mumps-par is a library and i would like to put it under pkgs/development/library, could you give me some advice on where to put the mumps package.

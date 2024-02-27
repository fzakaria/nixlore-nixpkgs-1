From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I can't compile my C++ program
Date: Tue, 27 Feb 2024 23:43:18 +0000
Message-ID: <291943.c1967920386@nixpkgs.nixlore.dev>
In-Reply-To: <291943@nixpkgs.nixlore.dev>
References: <291943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291943#issuecomment-1967920386
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have `libgtkmm-3.0-dev`-style packages. Usually the "dev" files are in the `dev` output of a package, where it can be picked up by `mkDerivation`, which we use for building fully packaged packages as well as transient development environments with "nix shell".
Installing development packages globally on your system would be a bad idea that Nix and NixOS solve.
The [First Steps on nix.dev](https://nix.dev/tutorials/first-steps/) may help you get started with these new concepts.

From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3Packages.opencv-contrib-python
Date: Sun, 11 Feb 2024 10:31:10 +0000
Message-ID: <273668.c1937536175@nixpkgs.nixlore.dev>
In-Reply-To: <273668@nixpkgs.nixlore.dev>
References: <273668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273668#issuecomment-1937536175
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still: packaging fooocus might be a bit more challenging than that:
- I had to use a 3 month old Nixpkgs version
- Fooocus has some interesting approaches to packaging: the entry script sets up the environment and installs dependencies. No setup.py.

In other words:
A Nix package will require some patching / modifications on top of the upstream project.

With the flake.nix I've wrote, at least you will be able to execute the project.

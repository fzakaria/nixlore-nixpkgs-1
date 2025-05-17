From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Sat, 17 May 2025 13:47:23 +0000
Message-ID: <361155.c2888405559@nixpkgs.nixlore.dev>
In-Reply-To: <361155@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#issuecomment-2888405559
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note - checked all the module links and got this:

already exists:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/inflate64/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/multivolumefile/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/py7zr/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pybcj/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyppmd/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyzstd/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/text2digits/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/wordninja/default.nix

still needed:

pkgs/development/python-modules/unrar2-cffi/default.nix

----

so i'll try to put in a PR for unrar2-cffi
